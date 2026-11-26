import 'package:bulmaca_motoru/bulmaca_motoru.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_tuzakli_bilmeceler/oyun_tuzakli_bilmeceler.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(tuzakliBilmeceConfig.title.length, 33);
    expect(tuzakliBilmeceConfig.tagline.length, 33);
    for (final s in tuzakliBilmeceConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(tuzakliBilmeceRules.levelCount, 100000);
  });

  test('bölümler üretilir, doğrulanır ve kaydedilip geri yüklenir', () {
    final planner = LevelPlanner(gameId: tuzakliBilmeceId, optionalMechanics: const []);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      final gl = tuzakliBilmeceRules.build(planner.spec(lv));
      expect(gl.validation.ok, isTrue, reason: 'bölüm $lv');
      expect(FLevel.fromJson(gl.puzzle.toJson()).toJson().toString(), gl.puzzle.toJson().toString());
      expect(tuzakliBilmeceRules.logic.check(gl.puzzle), isNull);
    }
  });
}
