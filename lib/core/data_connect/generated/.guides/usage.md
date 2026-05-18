# Basic Usage

```dart
BoraConnector.instance.RegistrarPagamentoManual(registrarPagamentoManualVariables).execute();
BoraConnector.instance.SalvarPerfilUsuarioBasico(salvarPerfilUsuarioBasicoVariables).execute();
BoraConnector.instance.ConfirmarPresencaJogo(confirmarPresencaJogoVariables).execute();
BoraConnector.instance.CancelarPresencaJogo(cancelarPresencaJogoVariables).execute();
BoraConnector.instance.SalvarProgressoPrimeiroAcesso(salvarProgressoPrimeiroAcessoVariables).execute();
BoraConnector.instance.SalvarPerfilEsportivoPrimeiroAcesso(salvarPerfilEsportivoPrimeiroAcessoVariables).execute();
BoraConnector.instance.SalvarPerfilTecnicoPrimeiroAcesso(salvarPerfilTecnicoPrimeiroAcessoVariables).execute();
BoraConnector.instance.SalvarSkillsPrimeiroAcesso(salvarSkillsPrimeiroAcessoVariables).execute();
BoraConnector.instance.SalvarCartinhaPrimeiroAcesso(salvarCartinhaPrimeiroAcessoVariables).execute();
BoraConnector.instance.ListarMeusGrupos().execute();

```

## Optional Fields

Some operations may have optional fields. In these cases, the Flutter SDK exposes a builder method, and will have to be set separately.

Optional fields can be discovered based on classes that have `Optional` object types.

This is an example of a mutation with an optional field:

```dart
await BoraConnector.instance.BuscarPartidasPublicas({ ... })
.limit(...)
.execute();
```

Note: the above example is a mutation, but the same logic applies to query operations as well. Additionally, `createMovie` is an example, and may not be available to the user.

