import 'package:dsh_app/state/provider_response.dart';
import 'package:dsh_app/state/providers_state.dart';
import 'package:dsh_app/ui/providers/provider_detail_page.dart';
import 'package:dsh_app/ui/providers/provider_response_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import '../shell/golden_harness.dart' show goldenApp, loadGoldenFonts;
import 'support.dart';

class _FakeProbe implements ProviderModelProbe {
  _FakeProbe(this.answers);

  final Map<String, ProviderProbeResult> answers;
  final calls = <({String model, String key, ProviderApi api})>[];
  bool closed = false;

  @override
  Future<ProviderProbeResult> test({
    required ProviderApi api,
    required String baseUrl,
    required String modelId,
    required String apiKey,
    Map<String, String> headers = const {},
  }) async {
    calls.add((model: modelId, key: apiKey, api: api));
    return answers[modelId] ?? const ProviderProbeResult.failed(ProviderProbeOutcome.network);
  }

  @override
  void close() => closed = true;
}

Future<void> _pump(WidgetTester tester, Widget home, List<Override> overrides) async {
  await tester.runAsync(loadGoldenFonts);
  tester.view.devicePixelRatio = 2;
  tester.view.physicalSize = const Size(390 * 2, 1200 * 2);
  tester.view.padding = const FakeViewPadding(top: 64, bottom: 48);
  tester.view.viewPadding = const FakeViewPadding(top: 64, bottom: 48);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(goldenApp(home: home, brightness: Brightness.light, overrides: overrides));
  await settle(tester);
}

void main() {
  testWidgets('response test marks answering and failing models', (tester) async {
    final probe = _FakeProbe({
      'qwen3-coder': const ProviderProbeResult.ok(statusCode: 200),
      'glm-4.6': const ProviderProbeResult.failed(ProviderProbeOutcome.unauthorized, statusCode: 401),
      'kimi-k2-0905': const ProviderProbeResult.failed(ProviderProbeOutcome.notFound, statusCode: 404),
    });
    await _pump(tester, ProviderResponsePage(provider: CustomProvider.fromProfile(gateway)), [
      ...providerOverrides(sampleBackend(), vault: MemoryProviderKeyVault({'custom-mygw': 'sk-gw'})),
      providerModelProbeFactoryProvider.overrideWithValue(() => probe),
    ]);

    expect(find.byType(ProviderResponsePage), findsOneWidget);
    await tester.tap(find.text('测试全部模型'));
    await settle(tester);

    expect(find.text('有响应'), findsOneWidget);
    expect(find.text('没有响应 · Key 被拒绝'), findsOneWidget);
    expect(find.text('没有响应 · 找不到模型'), findsOneWidget);
    expect(find.text('1 个有响应 · 2 个没有响应'), findsOneWidget);
    expect(probe.calls, hasLength(3));
    expect(probe.calls.every((call) => call.key == 'sk-gw'), isTrue);
    expect(probe.closed, isTrue);
  });

  testWidgets('a typed key is used for this run and not saved', (tester) async {
    final probe = _FakeProbe({'qwen3-coder': const ProviderProbeResult.ok(statusCode: 200)});
    final vault = MemoryProviderKeyVault();
    await _pump(tester, ProviderResponsePage(provider: CustomProvider.fromProfile(gateway)), [
      ...providerOverrides(sampleBackend(), vault: vault),
      providerModelProbeFactoryProvider.overrideWithValue(() => probe),
    ]);

    await tester.enterText(find.byType(TextField), 'sk-typed');
    await tester.tap(find.text('测试全部模型'));
    await settle(tester);

    expect(probe.calls, hasLength(3));
    expect(probe.calls.every((call) => call.key == 'sk-typed'), isTrue);
    expect(vault.data, isEmpty);
  });

  testWidgets('detail opens the response test page', (tester) async {
    await _pump(tester, const ProviderDetailPage(providerId: 'custom-mygw'), [
      ...providerOverrides(sampleBackend(), vault: MemoryProviderKeyVault({'custom-mygw': 'sk-gw'})),
      providerModelProbeFactoryProvider.overrideWithValue(() => _FakeProbe(const {})),
    ]);

    await tester.ensureVisible(find.text('测试响应'));
    await tester.tap(find.text('测试响应'));
    await settle(tester);
    expect(find.byType(ProviderResponsePage), findsOneWidget);
    expect(find.text('测试全部模型'), findsOneWidget);
  });
}
