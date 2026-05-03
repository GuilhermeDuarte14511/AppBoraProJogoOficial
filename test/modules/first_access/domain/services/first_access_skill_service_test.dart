import 'package:flutter_test/flutter_test.dart';

import 'package:bora_jogo/core/enums/nivel_tecnico_enum.dart';
import 'package:bora_jogo/core/enums/posicao_jogador_enum.dart';
import 'package:bora_jogo/core/enums/skill_jogador_enum.dart';
import 'package:bora_jogo/modules/first_access/domain/services/first_access_skill_service.dart';

void main() {
  group('FirstAccessSkillService', () {
    const service = FirstAccessSkillService();

    test('sugere skills de atacante a partir do nivel tecnico', () {
      final skills = service.suggestSkills(
        usuarioId: 'usuario-1',
        nivelTecnico: NivelTecnicoEnum.bom,
        posicao: PosicaoJogadorEnum.atacante,
      );

      expect(skills.usuarioId, 'usuario-1');
      expect(skills.finalizacao.value, 76);
      expect(skills.ritmo.value, 73);
      expect(skills.drible.value, 73);
      expect(skills.defesa.value, 60);
      expect(skills.reflexo, isNull);
      expect(skills.overall.value, greaterThan(0));
    });

    test('sugere skills específicas para goleiro', () {
      final skills = service.suggestSkills(
        usuarioId: 'goleiro-1',
        nivelTecnico: NivelTecnicoEnum.regular,
        posicao: PosicaoJogadorEnum.goleiro,
      );

      expect(skills.ritmo.value, 0);
      expect(skills.finalizacao.value, 0);
      expect(skills.drible.value, 0);
      expect(skills.reflexo?.value, 68);
      expect(skills.posicionamento?.value, 66);
      expect(skills.saidaBola?.value, 62);
      expect(skills.agilidade?.value, 63);
      expect(skills.overall.value, greaterThan(0));
    });

    test('recalcula overall ao atualizar uma skill', () {
      final original = service.suggestSkills(
        usuarioId: 'usuario-2',
        nivelTecnico: NivelTecnicoEnum.bom,
        posicao: PosicaoJogadorEnum.atacante,
      );

      final updated = service.updateSkill(
        skills: original,
        posicao: PosicaoJogadorEnum.atacante,
        skill: SkillJogadorEnum.finalizacao,
        value: 99,
      );

      expect(updated.finalizacao.value, 99);
      expect(updated.overall.value, greaterThan(original.overall.value));
    });
  });
}
