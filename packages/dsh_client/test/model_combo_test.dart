import 'package:dsh_client/dsh_client.dart';
import 'package:test/test.dart';

void main() {
  List<ModelRef> members() => const [ModelRef(provider: 'a', model: 'x')];

  test('a combo without a cooldown uses the 60 s default', () {
    final combo = ModelCombo.fromJson({
      'name': 'utama',
      'models': [for (final member in members()) member.toJson()],
    });
    expect(combo, isNotNull);
    expect(combo!.strategy, ComboStrategy.fallback);
    expect(combo.mode, ComboMode.fallback);
    expect(combo.cooldownSeconds, 60);
  });

  test('a stored cooldown is clamped to 5..60', () {
    int cooldown(Object? value) =>
        ModelCombo.fromJson({'name': 'utama', 'cooldownSeconds': value, 'models': [for (final member in members()) member.toJson()]})!
            .cooldownSeconds;
    expect(cooldown(-5), 5);
    expect(cooldown(0), 5);
    expect(cooldown(5), 5);
    expect(cooldown(30), 30);
    expect(cooldown(60), 60);
    expect(cooldown(90), 60);
    expect(cooldown(9999), 60);
  });

  test('toJson keeps the cooldown and strategy for the bridge write', () {
    final combo = ModelCombo(name: 'utama', strategy: ComboStrategy.fallback, models: members(), cooldownSeconds: 30);
    expect(combo.toJson()['cooldownSeconds'], 30);
    expect(combo.toJson()['strategy'], 'fallback');
    expect(combo.toJson()['mode'], 'fallback');
    expect((combo.toJson()['models'] as List).single, {'provider': 'a', 'model': 'x'});
  });
}
