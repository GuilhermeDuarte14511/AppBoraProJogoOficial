-- Seed inicial local para Bora Jogo.
-- Execute em um Postgres vazio depois de aplicar/migrar o schema Data Connect.

begin;

insert into usuarios (
  id, auth_id, nome, apelido, email, telefone, foto_url, cidade,
  posicao_principal, posicoes_secundarias, pe_dominante,
  nivel_tecnico_inicial, tipo_jogador, estilos_de_jogo,
  numero_camisa, overall, nivel_carta, ativo,
  created_at, updated_at
) values
  ('joao', 'seed-auth-joao', 'João Silva', 'J10', 'joao@borajogo.app', '+55 11 90000-0001', null, 'São Paulo',
   'atacante', array['ponta'], 'direito', 82, 'mensalista', array['Finalizador', 'Velocista'], 10, 82, 'ouro', true, now(), now()),
  ('lucas', 'seed-auth-lucas', 'Lucas Martins', 'Lukinha', 'lucas@borajogo.app', '+55 11 90000-0002', null, 'São Paulo',
   'meia', array['volante'], 'direito', 78, 'organizador', array['Armador'], 8, 78, 'ouro', true, now(), now()),
  ('pedro', 'seed-auth-pedro', 'Pedro Souza', 'Paredão', 'pedro@borajogo.app', '+55 11 90000-0003', null, 'São Paulo',
   'goleiro', array[]::text[], 'direito', 84, 'mensalista', array['Goleiro raiz'], 1, 84, 'ouro', true, now(), now()),
  ('rafael', 'seed-auth-rafael', 'Rafael Torres', 'Rafa', 'rafael@borajogo.app', '+55 11 90000-0004', null, 'São Paulo',
   'zagueiro', array['lateral'], 'direito', 76, 'avulso', array['Marcador'], 3, 76, 'ouro', true, now(), now()),
  ('bruno', 'seed-auth-bruno', 'Bruno Lima', 'Canhoto', 'bruno@borajogo.app', '+55 11 90000-0005', null, 'São Paulo',
   'ponta', array['atacante'], 'esquerdo', 80, 'mensalista', array['Velocista'], 11, 80, 'ouro', true, now(), now()),
  ('diego', 'seed-auth-diego', 'Diego Alves', 'Motorzinho', 'diego@borajogo.app', '+55 11 90000-0006', null, 'São Paulo',
   'volante', array['meia'], 'direito', 75, 'avulso', array['Coringa'], 5, 75, 'ouro', true, now(), now());

insert into first_access_progress (
  id, usuario_id, status, onboarding_visto, started_at, completed_at, updated_at
) values
  ('joao', 'joao', 'completo', true, now(), now(), now()),
  ('lucas', 'lucas', 'completo', true, now(), now(), now()),
  ('pedro', 'pedro', 'completo', true, now(), now(), now()),
  ('rafael', 'rafael', 'completo', true, now(), now(), now()),
  ('bruno', 'bruno', 'completo', true, now(), now(), now()),
  ('diego', 'diego', 'completo', true, now(), now(), now());

insert into jogador_skills (
  id, usuario_id, ritmo, finalizacao, passe, drible, defesa, fisico,
  reflexo, posicionamento, saida_bola, agilidade, overall, nivel_carta, updated_at
) values
  ('skills-joao', 'joao', 88, 86, 76, 84, 48, 79, 50, 77, 55, 85, 82, 'ouro', now()),
  ('skills-lucas', 'lucas', 76, 72, 84, 80, 65, 74, 50, 79, 60, 78, 78, 'ouro', now()),
  ('skills-pedro', 'pedro', 45, 20, 72, 55, 78, 80, 91, 88, 76, 84, 84, 'ouro', now()),
  ('skills-rafael', 'rafael', 72, 45, 70, 62, 84, 82, 50, 78, 58, 70, 76, 'ouro', now()),
  ('skills-bruno', 'bruno', 86, 79, 76, 85, 52, 76, 50, 75, 55, 84, 80, 'ouro', now()),
  ('skills-diego', 'diego', 78, 64, 80, 74, 78, 80, 50, 80, 64, 76, 75, 'ouro', now());

insert into cartinhas_jogador (
  id, usuario_id, nome, apelido, foto_url, posicao, pe_dominante,
  numero_camisa, overall, nivel_carta, ritmo, finalizacao, passe, drible,
  defesa, fisico, reflexo, posicionamento, saida_bola, agilidade,
  jogos, gols, assistencias, vitorias, nota_media, created_at, updated_at
) values
  ('cartinha-joao', 'joao', 'João Silva', 'J10', null, 'atacante', 'direito',
   10, 82, 'ouro', 88, 86, 76, 84, 48, 79, 50, 77, 55, 85, 0, 0, 0, 0, 0, now(), now()),
  ('cartinha-lucas', 'lucas', 'Lucas Martins', 'Lukinha', null, 'meia', 'direito',
   8, 78, 'ouro', 76, 72, 84, 80, 65, 74, 50, 79, 60, 78, 0, 0, 0, 0, 0, now(), now()),
  ('cartinha-pedro', 'pedro', 'Pedro Souza', 'Paredão', null, 'goleiro', 'direito',
   1, 84, 'ouro', 45, 20, 72, 55, 78, 80, 91, 88, 76, 84, 0, 0, 0, 0, 0, now(), now()),
  ('cartinha-rafael', 'rafael', 'Rafael Torres', 'Rafa', null, 'zagueiro', 'direito',
   3, 76, 'ouro', 72, 45, 70, 62, 84, 82, 50, 78, 58, 70, 0, 0, 0, 0, 0, now(), now()),
  ('cartinha-bruno', 'bruno', 'Bruno Lima', 'Canhoto', null, 'ponta', 'esquerdo',
   11, 80, 'ouro', 86, 79, 76, 85, 52, 76, 50, 75, 55, 84, 0, 0, 0, 0, 0, now(), now()),
  ('cartinha-diego', 'diego', 'Diego Alves', 'Motorzinho', null, 'volante', 'direito',
   5, 75, 'ouro', 78, 64, 80, 74, 78, 80, 50, 80, 64, 76, 0, 0, 0, 0, 0, now(), now());

insert into grupos (
  id, nome, descricao, foto_url, cidade, local_padrao, dia_semana,
  horario_padrao, duracao_minutos, valor_mensal_centavos,
  valor_avulso_centavos, limite_jogadores, criado_por_id,
  permite_convidados, exige_aprovacao_externos, permite_ranking,
  permite_evolucao_cartinha, ativo, created_at, updated_at
) values (
  'grupo-pelada-quarta', 'Pelada Quarta 21h',
  'Grupo semanal da quarta à noite na Arena Soccer Club.',
  null, 'São Paulo', 'Arena Soccer Club', 'quarta', '21:00', 90,
  12000, 3000, 14, 'joao', true, true, true, true, true, now(), now()
);

insert into grupo_membros (
  id, grupo_id, usuario_id, papel, status, mensalista, data_entrada, created_at, updated_at
) values
  ('membro-joao', 'grupo-pelada-quarta', 'joao', 'dono', 'ativo', true, current_date, now(), now()),
  ('membro-lucas', 'grupo-pelada-quarta', 'lucas', 'administrador', 'ativo', true, current_date, now(), now()),
  ('membro-pedro', 'grupo-pelada-quarta', 'pedro', 'jogador', 'ativo', true, current_date, now(), now()),
  ('membro-rafael', 'grupo-pelada-quarta', 'rafael', 'jogador', 'ativo', true, current_date, now(), now()),
  ('membro-bruno', 'grupo-pelada-quarta', 'bruno', 'jogador', 'ativo', true, current_date, now(), now()),
  ('membro-diego', 'grupo-pelada-quarta', 'diego', 'jogador', 'ativo', true, current_date, now(), now());

insert into partidas (
  id, grupo_id, titulo, descricao, data_hora_inicio, data_hora_fim,
  local, tipo, status, limite_jogadores, valor_avulso_centavos,
  permite_convidados, exige_aprovacao_externos, contabiliza_ranking,
  permite_evolucao_overall, criada_por_id, created_at, updated_at
) values (
  'partida-hoje', 'grupo-pelada-quarta', 'Pelada Quarta 21h',
  'Jogo semanal na Arena Soccer Club',
  timestamp '2026-04-30 21:00:00-03', timestamp '2026-04-30 22:30:00-03',
  'Arena Soccer Club', 'recorrente', 'aberta', 14, 3000,
  true, true, true, true, 'joao', now(), now()
);

insert into partida_jogadores (
  id, partida_id, usuario_id, status_presenca, origem, ordem_lista_espera,
  confirmado_em, created_at, updated_at
) values
  ('pj-joao', 'partida-hoje', 'joao', 'confirmado', 'mensalista', null, now(), now(), now()),
  ('pj-lucas', 'partida-hoje', 'lucas', 'confirmado', 'mensalista', null, now(), now(), now()),
  ('pj-pedro', 'partida-hoje', 'pedro', 'confirmado', 'mensalista', null, now(), now(), now()),
  ('pj-rafael', 'partida-hoje', 'rafael', 'confirmado', 'mensalista', null, now(), now(), now()),
  ('pj-bruno', 'partida-hoje', 'bruno', 'confirmado', 'mensalista', null, now(), now(), now()),
  ('pj-diego', 'partida-hoje', 'diego', 'confirmado', 'mensalista', null, now(), now(), now());

insert into pagamentos (
  id, grupo_id, usuario_id, partida_id, competencia, valor_centavos,
  metodo_pagamento, status, pago_em, registrado_por_id, observacao,
  created_at, updated_at
) values
  ('pag-joao-2026-04', 'grupo-pelada-quarta', 'joao', null, '2026-04', 12000, 'pixManual', 'pago', now(), 'joao', 'Mensalidade abril', now(), now()),
  ('pag-lucas-2026-04', 'grupo-pelada-quarta', 'lucas', null, '2026-04', 12000, 'pixManual', 'pendente', null, 'joao', 'Aguardando confirmação', now(), now()),
  ('pag-pedro-2026-04', 'grupo-pelada-quarta', 'pedro', null, '2026-04', 12000, 'dinheiro', 'pago', now(), 'joao', 'Mensalidade abril', now(), now());

insert into caixa_movimentacoes (
  id, grupo_id, pagamento_id, tipo, descricao, valor_centavos, data_movimento, criado_por_id, created_at
) values
  ('cx-pag-joao', 'grupo-pelada-quarta', 'pag-joao-2026-04', 'entrada', 'Mensalidade João J10 - abril/2026', 12000, now(), 'joao', now()),
  ('cx-pag-pedro', 'grupo-pelada-quarta', 'pag-pedro-2026-04', 'entrada', 'Mensalidade Pedro Paredão - abril/2026', 12000, now(), 'joao', now());

insert into times_partida (id, partida_id, nome, cor, media_overall, created_at) values
  ('time-a', 'partida-hoje', 'Time A', '#EF4444', 80.7, now()),
  ('time-b', 'partida-hoje', 'Time B', '#571BC1', 78.3, now());

insert into time_jogadores (id, time_partida_id, usuario_id, created_at) values
  ('tj-a-joao', 'time-a', 'joao', now()),
  ('tj-a-pedro', 'time-a', 'pedro', now()),
  ('tj-a-rafael', 'time-a', 'rafael', now()),
  ('tj-b-lucas', 'time-b', 'lucas', now()),
  ('tj-b-bruno', 'time-b', 'bruno', now()),
  ('tj-b-diego', 'time-b', 'diego', now());

insert into estatisticas_partida (
  id, partida_id, usuario_id, time_partida_id, gols, assistencias, vitorias,
  nota, cartao_amarelo, cartao_vermelho, melhor_da_partida,
  destaque_ofensivo, destaque_defensivo, observacao, created_at
) values
  ('stat-joao', 'partida-hoje', 'joao', 'time-a', 2, 1, 1, 8.7, false, false, true, true, false, 'Decidiu o jogo.', now()),
  ('stat-bruno', 'partida-hoje', 'bruno', 'time-b', 1, 1, 0, 7.8, false, false, false, true, false, null, now()),
  ('stat-rafael', 'partida-hoje', 'rafael', 'time-a', 0, 0, 1, 7.0, true, false, false, false, true, null, now());

insert into estatisticas_goleiro_partida (
  id, partida_id, usuario_id, time_partida_id, gols_sofridos,
  defesas_importantes, sem_sofrer_gol, assistencias, nota,
  cartao_amarelo, cartao_vermelho, melhor_da_partida, observacao, created_at
) values
  ('gk-pedro', 'partida-hoje', 'pedro', 'time-a', 3, 5, false, 0, 8.1, false, false, false, 'Cinco defesas importantes.', now());

insert into historico_overall (
  id, usuario_id, partida_id, overall_anterior, overall_novo,
  skill_alterada, valor_anterior, valor_novo, motivo, created_at
) values
  ('hist-joao-finalizacao', 'joao', 'partida-hoje', 81, 82, 'finalizacao', 78, 79, 'Melhor da partida com dois gols.', now());

insert into solicitacoes_entrada (
  id, grupo_id, partida_id, usuario_id, mensagem, status,
  avaliado_por_id, avaliado_em, created_at
) values
  ('sol-diego', 'grupo-pelada-quarta', null, 'diego', 'Quero jogar quando tiver vaga.', 'aprovada', 'joao', now(), now());

insert into convites (
  id, grupo_id, partida_id, convidado_id, telefone_convidado, email_convidado,
  status, token, enviado_por_id, expira_em, respondido_em, created_at
) values
  ('conv-amigo', 'grupo-pelada-quarta', 'partida-hoje', null, '+55 11 90000-0099', null, 'enviado', 'seed-convite-pelada-quarta', 'joao', now() + interval '7 days', null, now());

insert into notificacoes (
  id, usuario_id, titulo, mensagem, tipo, lida, created_at
) values
  ('notif-joao-partida', 'joao', 'Pelada confirmada', 'Pelada Quarta 21h na Arena Soccer Club hoje às 21:00.', 'partida', false, now()),
  ('notif-lucas-pagamento', 'lucas', 'Pagamento pendente', 'Sua mensalidade de abril aguarda confirmação do admin.', 'pagamento', false, now());

commit;
