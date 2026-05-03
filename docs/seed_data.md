# Seed inicial

O projeto agora tem a mesma primeira massa em duas camadas:

- Mock Flutter: `lib/core/data/mock_bora_jogo_database.dart`
- Banco/Data Connect: `dataconnect/seed/seed.sql`

Dados principais:

- Grupo: Pelada Quarta 21h, Arena Soccer Club, mensal R$ 120, avulso R$ 30, limite 14.
- Jogadores: João "J10", Lucas "Lukinha", Pedro "Paredão", Rafael "Rafa", Bruno "Canhoto", Diego "Motorzinho".
- Partida: Pelada Quarta 21h, 30/04/2026 às 21:00, status aberta.
- Pagamentos: João e Pedro pagos, Lucas pendente.

Fluxo sugerido antes de produção:

```powershell
firebase dataconnect:services:list --project futorganizer-1f612
firebase dataconnect:sql:diff --project futorganizer-1f612
firebase dataconnect:sql:migrate bora-jogo --project futorganizer-1f612
firebase deploy --only dataconnect --project futorganizer-1f612
```

O deploy/migração não foi executado automaticamente para evitar alterações destrutivas no Cloud SQL sem revisão do SQL gerado.
