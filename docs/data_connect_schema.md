# Firebase Data Connect Schema Conceitual

Este projeto deixa a camada de infraestrutura pronta para substituir mocks por Firebase Data Connect/SQL Connect sem alterar `lib/`, domínio ou presentation.

Arquivos principais:

- `firebase.json`: aponta a configuração local para `dataconnect`.
- `dataconnect/dataconnect.yaml`: define o serviço local `bora-jogo`, região `southamerica-east1`, schema e connector.
- `dataconnect/schema/schema.gql`: schema relacional GraphQL que mapeia para Postgres.
- `dataconnect/bora/queries.gql`: queries iniciais do app.
- `dataconnect/bora/mutations.gql`: mutations iniciais do app.
- `dataconnect/seed/seed.sql`: massa inicial local.

## Decisões de modelagem

- Os IDs são `String` para casar com os modelos e fixtures atuais (`u1`, `g1`, `p1`).
- Tabelas e colunas Postgres usam snake_case via `@table(name:)` e `@col(name:)`.
- Campos GraphQL usam camelCase porque Data Connect reserva `_` para campos gerados.
- Valores monetários usam centavos (`Int`) para evitar perda de precisão.
- Status, papéis e demais classificações usam `String` para manter compatibilidade entre versões do Data Connect.
- Relações têm campos `{entidade}Id` explícitos e objetos relacionados com `@ref`.

## Tabelas

- `usuarios`: perfil público/esportivo vinculado ao `authId` do Firebase Auth.
- `jogador_skills`: skills e overall atual do jogador.
- `grupos`: dados principais da pelada recorrente.
- `grupo_membros`: papel, status e mensalidade de cada membro.
- `partidas`: partidas avulsas ou recorrentes.
- `partida_jogadores`: presença, origem e lista de espera.
- `solicitacoes_entrada`: pedidos de entrada em grupo ou partida.
- `convites`: convites enviados por admins ou membros.
- `pagamentos`: registros manuais de mensalidade, avulso ou isenção.
- `caixa_movimentacoes`: entradas, saídas e ajustes do caixa do grupo.
- `times_partida`: times salvos após sorteio.
- `time_jogadores`: jogadores associados aos times sorteados.
- `estatisticas_partida`: estatísticas de jogadores de linha.
- `estatisticas_goleiro_partida`: estatísticas específicas de goleiro.
- `historico_overall`: auditoria das evoluções de overall/skills.
- `notificacoes`: notificações persistidas para usuários.

## Connector inicial

Queries:

- `ListarMeusGrupos`
- `BuscarGrupo`
- `ListarPartidasDoGrupo`
- `ListarJogadoresDaPartida`
- `ListarRankingBasico`

Mutation:

- `RegistrarPagamentoManual`

## Próximos cuidados

- Adicionar regras de autorização mais fortes antes de produção, validando papel em `grupo_membros`.
- Trocar `auth_id` do seed pelos UIDs reais do Firebase Auth.
- Gerar SDK Flutter somente quando o projeto Firebase estiver definido.
