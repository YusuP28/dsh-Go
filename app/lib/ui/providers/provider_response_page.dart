import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../state/provider_keys.dart';
import '../../state/provider_response.dart';
import '../../state/providers_state.dart';
import '../common/list_page_row.dart';
import '../common/status_dot.dart';
import '../features/feature_widgets.dart';
import '../shell/page_frame.dart';
import '../theme/app_icons.dart';
import '../theme/theme.dart';

/// 「测试响应」: one tiny request per configured model. A model that answers is
/// usable; a model that does not cannot be used with this key and endpoint.
/// The test spends provider quota, so a successful answer is not proof of a
/// free model.
class ProviderResponsePage extends ConsumerStatefulWidget {
  const ProviderResponsePage({super.key, required this.provider});

  final CustomProvider provider;

  @override
  ConsumerState<ProviderResponsePage> createState() => _ProviderResponsePageState();
}

class _ProviderResponsePageState extends ConsumerState<ProviderResponsePage> {
  static const _parallel = 3;

  final _key = TextEditingController();
  final _results = <String, ProviderProbeResult>{};
  late final Future<void> _storedKeyReady;
  String? _storedKey;
  ProviderModelProbe? _probe;
  String? _error;
  bool _running = false;
  int _run = 0;

  List<ProviderModelSpec> get _models => widget.provider.models;

  String get _effectiveKey {
    final typed = normalizeProviderKey(_key.text);
    return typed.isEmpty ? (_storedKey ?? '') : typed;
  }

  @override
  void initState() {
    super.initState();
    _storedKeyReady = _readStoredKey();
  }

  Future<void> _readStoredKey() async {
    try {
      final key = (await ref.read(providerKeyVaultProvider).readAll())[widget.provider.id];
      if (key != null && key.isNotEmpty) _storedKey = key;
    } catch (_) {
      // The key may still be on the engine; the field below accepts one.
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _run++;
    _probe?.close();
    _key.dispose();
    super.dispose();
  }

  void _stop() {
    if (!_running) return;
    _run++;
    _probe?.close();
    _probe = null;
    setState(() => _running = false);
  }

  Future<void> _start() async {
    if (_running || _models.isEmpty) return;
    final api = widget.provider.api;
    if (api == null) {
      setState(() => _error = context.l10n.engineProviderResponseUnknownProtocol);
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    final token = ++_run;
    setState(() {
      _error = null;
      _running = true;
      _results.clear();
    });
    await _storedKeyReady;
    if (!mounted || token != _run) return;

    final probe = _probe = ref.read(providerModelProbeFactoryProvider)();
    final key = _effectiveKey;
    final baseUrl = widget.provider.baseUrl;
    final headers = widget.provider.headers;
    final queue = [..._models];
    final workers = math.min(_parallel, queue.length);

    Future<void> worker() async {
      while (queue.isNotEmpty && token == _run) {
        final model = queue.removeAt(0);
        ProviderProbeResult result;
        try {
          result = await probe.test(api: api, baseUrl: baseUrl, modelId: model.id, apiKey: key, headers: headers);
        } catch (_) {
          result = const ProviderProbeResult.failed(ProviderProbeOutcome.network);
        }
        if (!mounted || token != _run) return;
        setState(() => _results[model.id] = result);
      }
    }

    await Future.wait([for (var i = 0; i < workers; i++) worker()]);
    probe.close();
    if (_probe == probe) _probe = null;
    if (mounted && token == _run) setState(() => _running = false);
  }

  String _failureText(ProviderProbeResult result) {
    final l10n = context.l10n;
    return switch (result.outcome) {
      ProviderProbeOutcome.ok => l10n.engineProviderResponseOk,
      ProviderProbeOutcome.timeout => l10n.engineProviderResponseTimeout,
      ProviderProbeOutcome.network => l10n.engineProviderResponseNetwork,
      ProviderProbeOutcome.unauthorized => l10n.engineProviderResponseUnauthorized,
      ProviderProbeOutcome.paymentRequired => l10n.engineProviderResponsePayment,
      ProviderProbeOutcome.notFound => l10n.engineProviderResponseNotFound,
      ProviderProbeOutcome.rateLimited => l10n.engineProviderResponseRateLimited,
      ProviderProbeOutcome.httpError => l10n.engineProviderResponseHttp(result.statusCode ?? 0),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = DshColors.of(context);
    final api = widget.provider.api;
    final done = _results.length;
    final ok = _results.values.where((result) => result.ok).length;
    final failed = done - ok;
    final canStart = _models.isNotEmpty && api != null;

    return AppPage.list(
      title: l10n.engineProviderResponseTitle,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Text(
            l10n.engineProviderResponseIntro,
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ),
        if (api == null) FeatureNote(l10n.engineProviderResponseUnknownProtocol),
        if (widget.provider.apiKeyEnv != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              controller: _key,
              obscureText: true,
              autocorrect: false,
              enableSuggestions: false,
              enableIMEPersonalizedLearning: false,
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                labelText: 'API Key',
                helperText: _storedKey == null
                    ? l10n.engineProviderResponseKeyHint
                    : l10n.engineProviderResponseKeyStored,
                helperMaxLines: 2,
              ),
            ),
          ),
        if (_error case final error?)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Text(error, style: theme.textTheme.bodySmall?.copyWith(color: colors.danger)),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: !canStart ? null : (_running ? _stop : _start),
              icon: Icon(_running ? AppIcons.stopGenerating : AppIcons.play, size: 18),
              label: Text(_running ? l10n.engineProviderResponseStop : l10n.engineProviderResponseStart),
            ),
          ),
        ),
        if (_running || done > 0)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_running) ...[
                  LinearProgressIndicator(value: _models.isEmpty ? null : done / _models.length),
                  const SizedBox(height: 8),
                  Text(
                    l10n.engineProviderResponseProgress(done, _models.length),
                    style: theme.textTheme.bodySmall?.copyWith(color: colors.textTertiary),
                  ),
                ] else
                  Text(
                    l10n.engineProviderResponseSummary(ok, failed),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: failed == 0 ? colors.success : colors.textTertiary,
                    ),
                  ),
              ],
            ),
          ),
        if (_models.isEmpty)
          FeatureNote(l10n.engineProviderResponseNoModels)
        else
          ListPageCard(
            title: l10n.engineProviderModelCount(_models.length),
            children: [for (final model in _models) _row(context, model)],
          ),
        FeatureNote(l10n.engineProviderResponseNotice),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _row(BuildContext context, ProviderModelSpec model) {
    final l10n = context.l10n;
    final colors = DshColors.of(context);
    final result = _results[model.id];
    final testing = _running && result == null;
    final subtitle = result != null
        ? _failureText(result)
        : testing
        ? l10n.engineProviderResponseTesting
        : null;
    return ListPageRow(
      leading: testing
          ? SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2, color: colors.textTertiary))
          : result == null
          ? Icon(AppIcons.modelItem, size: 20, color: colors.textTertiary)
          : StatusDot(tone: result.ok ? StatusTone.ok : StatusTone.error),
      title: model.label,
      subtitle: subtitle,
      subtitleColor: result == null ? null : (result.ok ? colors.success : colors.danger),
      subtitleMaxLines: 2,
      chevron: false,
    );
  }
}
