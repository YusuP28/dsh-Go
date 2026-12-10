import 'dart:async';
import 'dart:convert';

import 'package:dsh_app/state/provider_response.dart';
import 'package:dsh_client/dsh_client.dart' show ProviderApi;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

String? _header(http.Request request, String name) {
  for (final entry in request.headers.entries) {
    if (entry.key.toLowerCase() == name) return entry.value;
  }
  return null;
}

void main() {
  test('OpenAI completions: URL, auth, headers and small body', () async {
    late http.Request captured;
    final probe = HttpProviderModelProbe(
      client: MockClient((request) async {
        captured = request;
        return http.Response('{"choices":[{"message":{"content":"2"}}]}', 200);
      }),
    );
    addTearDown(probe.close);

    final result = await probe.test(
      api: ProviderApi.openaiCompletions,
      baseUrl: 'https://gw.example.com/v1/',
      modelId: 'qwen3-coder',
      apiKey: 'sk-test',
      headers: {'x-title': 'DSH', 'Authorization': 'Bearer old'},
    );

    expect(result.ok, isTrue);
    expect(result.statusCode, 200);
    expect(captured.method, 'POST');
    expect(captured.url.toString(), 'https://gw.example.com/v1/chat/completions');
    expect(_header(captured, 'authorization'), 'Bearer sk-test');
    expect(_header(captured, 'x-title'), 'DSH');
    final body = jsonDecode(captured.body) as Map<String, dynamic>;
    expect(body['model'], 'qwen3-coder');
    expect(body['max_tokens'], 16);
    expect(body['messages'], [
      {'role': 'user', 'content': 'What is 1+1? Reply with the number only.'},
    ]);
  });

  test('Anthropic messages: endpoint, x-api-key and version', () async {
    late http.Request captured;
    final probe = HttpProviderModelProbe(
      client: MockClient((request) async {
        captured = request;
        return http.Response('{}', 200);
      }),
    );
    addTearDown(probe.close);

    await probe.test(
      api: ProviderApi.anthropicMessages,
      baseUrl: 'https://api.anthropic.com/v1',
      modelId: 'claude-sonnet-4-5',
      apiKey: 'sk-ant',
    );

    expect(captured.url.toString(), 'https://api.anthropic.com/v1/messages');
    expect(_header(captured, 'x-api-key'), 'sk-ant');
    expect(_header(captured, 'anthropic-version'), '2023-06-01');
    expect(_header(captured, 'authorization'), isNull);
    final body = jsonDecode(captured.body) as Map<String, dynamic>;
    expect(body['model'], 'claude-sonnet-4-5');
    expect(body['max_tokens'], 16);
  });

  test('Responses: endpoint and input body', () async {
    late http.Request captured;
    final probe = HttpProviderModelProbe(
      client: MockClient((request) async {
        captured = request;
        return http.Response('{}', 200);
      }),
    );
    addTearDown(probe.close);

    await probe.test(
      api: ProviderApi.openaiResponses,
      baseUrl: 'https://api.example.com/v1',
      modelId: 'gpt-5',
      apiKey: 'sk-test',
    );

    expect(captured.url.toString(), 'https://api.example.com/v1/responses');
    final body = jsonDecode(captured.body) as Map<String, dynamic>;
    expect(body['model'], 'gpt-5');
    expect(body['input'], 'What is 1+1? Reply with the number only.');
    expect(body['max_output_tokens'], 32);
  });

  test('HTTP failures keep their reason and status', () async {
    Future<ProviderProbeResult> answer(int status) async {
      final probe = HttpProviderModelProbe(client: MockClient((request) async => http.Response('{}', status)));
      final result = await probe.test(
        api: ProviderApi.openaiCompletions,
        baseUrl: 'https://gw.example.com/v1',
        modelId: 'm',
        apiKey: 'k',
      );
      probe.close();
      return result;
    }

    expect((await answer(401)).outcome, ProviderProbeOutcome.unauthorized);
    expect((await answer(402)).outcome, ProviderProbeOutcome.paymentRequired);
    expect((await answer(404)).outcome, ProviderProbeOutcome.notFound);
    expect((await answer(429)).outcome, ProviderProbeOutcome.rateLimited);
    expect((await answer(500)).outcome, ProviderProbeOutcome.httpError);
    expect((await answer(500)).statusCode, 500);
  });

  test('a 2xx without a JSON answer is not usable', () async {
    Future<ProviderProbeOutcome> outcome(String body) async {
      final probe = HttpProviderModelProbe(client: MockClient((request) async => http.Response(body, 200)));
      final result = await probe.test(
        api: ProviderApi.openaiCompletions,
        baseUrl: 'https://gw.example.com/v1',
        modelId: 'm',
        apiKey: 'k',
      );
      probe.close();
      return result.outcome;
    }

    expect(await outcome('<html>challenge</html>'), ProviderProbeOutcome.httpError);
    expect(await outcome('{"error":"bad model"}'), ProviderProbeOutcome.httpError);
  });

  test('timeout and network failures are distinct', () async {
    final hanging = HttpProviderModelProbe(
      client: MockClient((request) => Completer<http.Response>().future),
      timeout: const Duration(milliseconds: 5),
    );
    addTearDown(hanging.close);
    final timeout = await hanging.test(
      api: ProviderApi.openaiCompletions,
      baseUrl: 'https://gw.example.com/v1',
      modelId: 'm',
      apiKey: 'k',
    );
    expect(timeout.outcome, ProviderProbeOutcome.timeout);

    final offline = HttpProviderModelProbe(
      client: MockClient((request) async => throw http.ClientException('offline')),
    );
    addTearDown(offline.close);
    final network = await offline.test(
      api: ProviderApi.openaiCompletions,
      baseUrl: 'https://gw.example.com/v1',
      modelId: 'm',
      apiKey: 'k',
    );
    expect(network.outcome, ProviderProbeOutcome.network);
  });
}
