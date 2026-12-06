import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'providers_state.dart';

/// What one tiny request to a model ended with.
enum ProviderProbeOutcome { ok, timeout, network, unauthorized, paymentRequired, notFound, rateLimited, httpError }

/// The answer of [ProviderModelProbe.test]. [ok] means the endpoint returned a
/// 2xx response for this model, not that the model is free to use.
class ProviderProbeResult {
  const ProviderProbeResult.ok({this.statusCode}) : outcome = ProviderProbeOutcome.ok;

  const ProviderProbeResult.failed(this.outcome, {this.statusCode}) : assert(outcome != ProviderProbeOutcome.ok);

  final ProviderProbeOutcome outcome;
  final int? statusCode;

  bool get ok => outcome == ProviderProbeOutcome.ok;
}

/// Sends the smallest chat request each protocol accepts. The real one uses
/// HTTP; tests override [providerModelProbeFactoryProvider] with a fake.
abstract class ProviderModelProbe {
  Future<ProviderProbeResult> test({
    required ProviderApi api,
    required String baseUrl,
    required String modelId,
    required String apiKey,
    Map<String, String> headers = const {},
  });

  /// Aborts requests still in flight. Safe to call more than once.
  void close();
}

/// The URL each protocol posts to, built from the same Base URL the engine
/// stores (an endpoint suffix already present is not doubled).
Uri providerProbeUrl(String baseUrl, ProviderApi api) {
  final base = Uri.parse(normalizeBaseUrl(baseUrl, api));
  final path = switch (api) {
    ProviderApi.openaiCompletions => '${base.path}/chat/completions',
    ProviderApi.openaiResponses => '${base.path}/responses',
    ProviderApi.anthropicMessages => '${base.path}/v1/messages',
  };
  return base.removeFragment().replace(path: path);
}

/// The request body per protocol: one short user turn, small output cap.
String providerProbeBody(ProviderApi api, String modelId) => jsonEncode(switch (api) {
  ProviderApi.openaiCompletions => {
    'model': modelId,
    'messages': [
      {'role': 'user', 'content': 'What is 1+1? Reply with the number only.'},
    ],
    'max_tokens': 16,
  },
  ProviderApi.openaiResponses => {'model': modelId, 'input': 'What is 1+1? Reply with the number only.', 'max_output_tokens': 32},
  ProviderApi.anthropicMessages => {
    'model': modelId,
    'max_tokens': 16,
    'messages': [
      {'role': 'user', 'content': 'What is 1+1? Reply with the number only.'},
    ],
  },
});

/// Provider headers plus the auth header the protocol expects. A key typed or
/// stored in the app wins over an Authorization / x-api-key header; with no
/// key those custom headers are kept, so keyless endpoints still work.
Map<String, String> providerProbeHeaders({
  required ProviderApi api,
  required String apiKey,
  Map<String, String> headers = const {},
}) {
  final result = <String, String>{};
  for (final entry in headers.entries) {
    final name = entry.key.toLowerCase();
    if (apiKey.isNotEmpty && (name == 'authorization' || name == 'x-api-key')) continue;
    result[entry.key] = entry.value;
  }
  bool has(String name) => result.keys.any((key) => key.toLowerCase() == name);
  if (apiKey.isNotEmpty) {
    switch (api) {
      case ProviderApi.openaiCompletions:
      case ProviderApi.openaiResponses:
        result['Authorization'] = 'Bearer $apiKey';
      case ProviderApi.anthropicMessages:
        result['x-api-key'] = apiKey;
        if (!has('anthropic-version')) result['anthropic-version'] = '2023-06-01';
    }
  } else if (api == ProviderApi.anthropicMessages && !has('anthropic-version')) {
    result['anthropic-version'] = '2023-06-01';
  }
  if (!has('content-type')) result['Content-Type'] = 'application/json';
  return result;
}

class HttpProviderModelProbe implements ProviderModelProbe {
  HttpProviderModelProbe({http.Client? client, this.timeout = const Duration(seconds: 20)})
    : _client = client ?? http.Client();

  final http.Client _client;
  final Duration timeout;
  bool _closed = false;

  @override
  Future<ProviderProbeResult> test({
    required ProviderApi api,
    required String baseUrl,
    required String modelId,
    required String apiKey,
    Map<String, String> headers = const {},
  }) async {
    if (_closed) return const ProviderProbeResult.failed(ProviderProbeOutcome.network);
    try {
      final response = await _client
          .post(
            providerProbeUrl(baseUrl, api),
            headers: providerProbeHeaders(api: api, apiKey: apiKey, headers: headers),
            body: providerProbeBody(api, modelId),
          )
          .timeout(timeout);
      final status = response.statusCode;
      if (status >= 200 && status < 300) {
        // Parse the response to check if the model actually returned content.
        try {
          final body = jsonDecode(response.body);
          final text = _extractProbeText(body, api);
          if (text.isNotEmpty) return ProviderProbeResult.ok(statusCode: status);
        } catch (_) {
          // Not JSON or parsing failed: fall through to a failed probe.
        }
        return ProviderProbeResult.failed(ProviderProbeOutcome.httpError, statusCode: status);
      }
      return ProviderProbeResult.failed(switch (status) {
        401 || 403 => ProviderProbeOutcome.unauthorized,
        402 => ProviderProbeOutcome.paymentRequired,
        404 => ProviderProbeOutcome.notFound,
        429 => ProviderProbeOutcome.rateLimited,
        _ => ProviderProbeOutcome.httpError,
      }, statusCode: status);
    } on TimeoutException {
      return const ProviderProbeResult.failed(ProviderProbeOutcome.timeout);
    } on http.ClientException {
      return const ProviderProbeResult.failed(ProviderProbeOutcome.network);
    } on SocketException {
      return const ProviderProbeResult.failed(ProviderProbeOutcome.network);
    } catch (_) {
      return const ProviderProbeResult.failed(ProviderProbeOutcome.network);
    }
  }

  /// Extract the text content from a probe response.
  String _extractProbeText(Map body, ProviderApi api) {
    switch (api) {
      case ProviderApi.openaiCompletions:
        final choices = body['choices'];
        if (choices is List && choices.isNotEmpty) {
          final msg = choices.first['message'];
          if (msg is Map) {
            final content = msg['content'];
            if (content is String) return content.trim();
            if (content is List) {
              return content
                  .whereType<Map>()
                  .where((p) => p['type'] == 'text')
                  .map((p) => p['text'] as String?)
                  .whereType<String>()
                  .join()
                  .trim();
            }
          }
        }
        return '';
      case ProviderApi.openaiResponses:
        final output = body['output'];
        if (output is List) {
          for (final item in output) {
            if (item is Map) {
              final content = item['content'];
              if (content is List) {
                for (final c in content) {
                  if (c is Map && c['type'] == 'text' && c['text'] is String) {
                    return (c['text'] as String).trim();
                  }
                }
              }
              if (item['type'] == 'message' && item['text'] is String) {
                return (item['text'] as String).trim();
              }
            }
          }
        }
        // Also check output_text (some responses)
        if (body['output_text'] is String) return (body['output_text'] as String).trim();
        return '';
      case ProviderApi.anthropicMessages:
        final content = body['content'];
        if (content is List) {
          return content
              .whereType<Map>()
              .where((p) => p['type'] == 'text')
              .map((p) => p['text'] as String?)
              .whereType<String>()
              .join()
              .trim();
        }
        return '';
    }
  }

  @override
  void close() {
    if (_closed) return;
    _closed = true;
    _client.close();
  }
}

/// Creates one probe per page run, so closing it on stop only aborts that run.
final providerModelProbeFactoryProvider = Provider<ProviderModelProbe Function()>((ref) => HttpProviderModelProbe.new);
