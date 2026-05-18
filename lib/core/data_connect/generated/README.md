# bora_jogo_data_connect SDK

## Installation
```sh
flutter pub get firebase_data_connect
flutterfire configure
```
For more information, see [Flutter for Firebase installation documentation](https://firebase.google.com/docs/data-connect/flutter-sdk#use-core).

## Data Connect instance
Each connector creates a static class, with an instance of the `DataConnect` class that can be used to connect to your Data Connect backend and call operations.

### Connecting to the emulator

```dart
String host = 'localhost'; // or your host name
int port = 9399; // or your port number
BoraConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### ListarMeusGrupos
#### Required Arguments
```dart
// No required arguments
BoraConnector.instance.listarMeusGrupos().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListarMeusGruposData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BoraConnector.instance.listarMeusGrupos();
ListarMeusGruposData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BoraConnector.instance.listarMeusGrupos().ref();
ref.execute();

ref.subscribe(...);
```


### ListarMinhasEstatisticas
#### Required Arguments
```dart
// No required arguments
BoraConnector.instance.listarMinhasEstatisticas().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListarMinhasEstatisticasData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BoraConnector.instance.listarMinhasEstatisticas();
ListarMinhasEstatisticasData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BoraConnector.instance.listarMinhasEstatisticas().ref();
ref.execute();

ref.subscribe(...);
```


### BuscarGrupo
#### Required Arguments
```dart
String grupoId = ...;
BoraConnector.instance.buscarGrupo(
  grupoId: grupoId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<BuscarGrupoData, BuscarGrupoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BoraConnector.instance.buscarGrupo(
  grupoId: grupoId,
);
BuscarGrupoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String grupoId = ...;

final ref = BoraConnector.instance.buscarGrupo(
  grupoId: grupoId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListarPartidasDoGrupo
#### Required Arguments
```dart
String grupoId = ...;
BoraConnector.instance.listarPartidasDoGrupo(
  grupoId: grupoId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListarPartidasDoGrupoData, ListarPartidasDoGrupoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BoraConnector.instance.listarPartidasDoGrupo(
  grupoId: grupoId,
);
ListarPartidasDoGrupoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String grupoId = ...;

final ref = BoraConnector.instance.listarPartidasDoGrupo(
  grupoId: grupoId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListarJogadoresDaPartida
#### Required Arguments
```dart
String partidaId = ...;
BoraConnector.instance.listarJogadoresDaPartida(
  partidaId: partidaId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListarJogadoresDaPartidaData, ListarJogadoresDaPartidaVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BoraConnector.instance.listarJogadoresDaPartida(
  partidaId: partidaId,
);
ListarJogadoresDaPartidaData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String partidaId = ...;

final ref = BoraConnector.instance.listarJogadoresDaPartida(
  partidaId: partidaId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListarRankingBasico
#### Required Arguments
```dart
String grupoId = ...;
BoraConnector.instance.listarRankingBasico(
  grupoId: grupoId,
).execute();
```

#### Optional Arguments
We return a builder for each query. For ListarRankingBasico, we created `ListarRankingBasicoBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class ListarRankingBasicoVariablesBuilder {
  ...
   ListarRankingBasicoVariablesBuilder limite(int? t) {
   _limite.value = t;
   return this;
  }

  ...
}
BoraConnector.instance.listarRankingBasico(
  grupoId: grupoId,
)
.limite(limite)
.execute();
```

#### Return Type
`execute()` returns a `QueryResult<ListarRankingBasicoData, ListarRankingBasicoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BoraConnector.instance.listarRankingBasico(
  grupoId: grupoId,
);
ListarRankingBasicoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String grupoId = ...;

final ref = BoraConnector.instance.listarRankingBasico(
  grupoId: grupoId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ObterPrimeiroAcesso
#### Required Arguments
```dart
// No required arguments
BoraConnector.instance.obterPrimeiroAcesso().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ObterPrimeiroAcessoData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BoraConnector.instance.obterPrimeiroAcesso();
ObterPrimeiroAcessoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BoraConnector.instance.obterPrimeiroAcesso().ref();
ref.execute();

ref.subscribe(...);
```


### BuscarPartidasPublicas
#### Required Arguments
```dart
// No required arguments
BoraConnector.instance.buscarPartidasPublicas().execute();
```

#### Optional Arguments
We return a builder for each query. For BuscarPartidasPublicas, we created `BuscarPartidasPublicasBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class BuscarPartidasPublicasVariablesBuilder {
  ...
 
  BuscarPartidasPublicasVariablesBuilder limit(int? t) {
   _limit.value = t;
   return this;
  }

  ...
}
BoraConnector.instance.buscarPartidasPublicas()
.limit(limit)
.execute();
```

#### Return Type
`execute()` returns a `QueryResult<BuscarPartidasPublicasData, BuscarPartidasPublicasVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BoraConnector.instance.buscarPartidasPublicas();
BuscarPartidasPublicasData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BoraConnector.instance.buscarPartidasPublicas().ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### RegistrarPagamentoManual
#### Required Arguments
```dart
String id = ...;
String grupoId = ...;
String usuarioId = ...;
String competencia = ...;
int valorCentavos = ...;
String metodoPagamento = ...;
String caixaMovimentacaoId = ...;
BoraConnector.instance.registrarPagamentoManual(
  id: id,
  grupoId: grupoId,
  usuarioId: usuarioId,
  competencia: competencia,
  valorCentavos: valorCentavos,
  metodoPagamento: metodoPagamento,
  caixaMovimentacaoId: caixaMovimentacaoId,
).execute();
```

#### Optional Arguments
We return a builder for each query. For RegistrarPagamentoManual, we created `RegistrarPagamentoManualBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class RegistrarPagamentoManualVariablesBuilder {
  ...
   RegistrarPagamentoManualVariablesBuilder partidaId(String? t) {
   _partidaId.value = t;
   return this;
  }
  RegistrarPagamentoManualVariablesBuilder pagoEm(Timestamp? t) {
   _pagoEm.value = t;
   return this;
  }
  RegistrarPagamentoManualVariablesBuilder observacao(String? t) {
   _observacao.value = t;
   return this;
  }

  ...
}
BoraConnector.instance.registrarPagamentoManual(
  id: id,
  grupoId: grupoId,
  usuarioId: usuarioId,
  competencia: competencia,
  valorCentavos: valorCentavos,
  metodoPagamento: metodoPagamento,
  caixaMovimentacaoId: caixaMovimentacaoId,
)
.partidaId(partidaId)
.pagoEm(pagoEm)
.observacao(observacao)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<RegistrarPagamentoManualData, RegistrarPagamentoManualVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BoraConnector.instance.registrarPagamentoManual(
  id: id,
  grupoId: grupoId,
  usuarioId: usuarioId,
  competencia: competencia,
  valorCentavos: valorCentavos,
  metodoPagamento: metodoPagamento,
  caixaMovimentacaoId: caixaMovimentacaoId,
);
RegistrarPagamentoManualData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String grupoId = ...;
String usuarioId = ...;
String competencia = ...;
int valorCentavos = ...;
String metodoPagamento = ...;
String caixaMovimentacaoId = ...;

final ref = BoraConnector.instance.registrarPagamentoManual(
  id: id,
  grupoId: grupoId,
  usuarioId: usuarioId,
  competencia: competencia,
  valorCentavos: valorCentavos,
  metodoPagamento: metodoPagamento,
  caixaMovimentacaoId: caixaMovimentacaoId,
).ref();
ref.execute();
```


### SalvarPerfilUsuarioBasico
#### Required Arguments
```dart
String nome = ...;
String apelido = ...;
String email = ...;
String cidade = ...;
String posicaoPrincipal = ...;
String peDominante = ...;
int nivelTecnicoInicial = ...;
int overall = ...;
String nivelCarta = ...;
BoraConnector.instance.salvarPerfilUsuarioBasico(
  nome: nome,
  apelido: apelido,
  email: email,
  cidade: cidade,
  posicaoPrincipal: posicaoPrincipal,
  peDominante: peDominante,
  nivelTecnicoInicial: nivelTecnicoInicial,
  overall: overall,
  nivelCarta: nivelCarta,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SalvarPerfilUsuarioBasico, we created `SalvarPerfilUsuarioBasicoBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SalvarPerfilUsuarioBasicoVariablesBuilder {
  ...
   SalvarPerfilUsuarioBasicoVariablesBuilder telefone(String? t) {
   _telefone.value = t;
   return this;
  }

  ...
}
BoraConnector.instance.salvarPerfilUsuarioBasico(
  nome: nome,
  apelido: apelido,
  email: email,
  cidade: cidade,
  posicaoPrincipal: posicaoPrincipal,
  peDominante: peDominante,
  nivelTecnicoInicial: nivelTecnicoInicial,
  overall: overall,
  nivelCarta: nivelCarta,
)
.telefone(telefone)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SalvarPerfilUsuarioBasicoData, SalvarPerfilUsuarioBasicoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BoraConnector.instance.salvarPerfilUsuarioBasico(
  nome: nome,
  apelido: apelido,
  email: email,
  cidade: cidade,
  posicaoPrincipal: posicaoPrincipal,
  peDominante: peDominante,
  nivelTecnicoInicial: nivelTecnicoInicial,
  overall: overall,
  nivelCarta: nivelCarta,
);
SalvarPerfilUsuarioBasicoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String nome = ...;
String apelido = ...;
String email = ...;
String cidade = ...;
String posicaoPrincipal = ...;
String peDominante = ...;
int nivelTecnicoInicial = ...;
int overall = ...;
String nivelCarta = ...;

final ref = BoraConnector.instance.salvarPerfilUsuarioBasico(
  nome: nome,
  apelido: apelido,
  email: email,
  cidade: cidade,
  posicaoPrincipal: posicaoPrincipal,
  peDominante: peDominante,
  nivelTecnicoInicial: nivelTecnicoInicial,
  overall: overall,
  nivelCarta: nivelCarta,
).ref();
ref.execute();
```


### ConfirmarPresencaJogo
#### Required Arguments
```dart
String id = ...;
String partidaId = ...;
BoraConnector.instance.confirmarPresencaJogo(
  id: id,
  partidaId: partidaId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<ConfirmarPresencaJogoData, ConfirmarPresencaJogoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BoraConnector.instance.confirmarPresencaJogo(
  id: id,
  partidaId: partidaId,
);
ConfirmarPresencaJogoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String partidaId = ...;

final ref = BoraConnector.instance.confirmarPresencaJogo(
  id: id,
  partidaId: partidaId,
).ref();
ref.execute();
```


### CancelarPresencaJogo
#### Required Arguments
```dart
String id = ...;
String partidaId = ...;
BoraConnector.instance.cancelarPresencaJogo(
  id: id,
  partidaId: partidaId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CancelarPresencaJogoData, CancelarPresencaJogoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BoraConnector.instance.cancelarPresencaJogo(
  id: id,
  partidaId: partidaId,
);
CancelarPresencaJogoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String partidaId = ...;

final ref = BoraConnector.instance.cancelarPresencaJogo(
  id: id,
  partidaId: partidaId,
).ref();
ref.execute();
```


### SalvarProgressoPrimeiroAcesso
#### Required Arguments
```dart
String status = ...;
bool onboardingVisto = ...;
BoraConnector.instance.salvarProgressoPrimeiroAcesso(
  status: status,
  onboardingVisto: onboardingVisto,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SalvarProgressoPrimeiroAcesso, we created `SalvarProgressoPrimeiroAcessoBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SalvarProgressoPrimeiroAcessoVariablesBuilder {
  ...
   SalvarProgressoPrimeiroAcessoVariablesBuilder completedAt(Timestamp? t) {
   _completedAt.value = t;
   return this;
  }

  ...
}
BoraConnector.instance.salvarProgressoPrimeiroAcesso(
  status: status,
  onboardingVisto: onboardingVisto,
)
.completedAt(completedAt)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SalvarProgressoPrimeiroAcessoData, SalvarProgressoPrimeiroAcessoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BoraConnector.instance.salvarProgressoPrimeiroAcesso(
  status: status,
  onboardingVisto: onboardingVisto,
);
SalvarProgressoPrimeiroAcessoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String status = ...;
bool onboardingVisto = ...;

final ref = BoraConnector.instance.salvarProgressoPrimeiroAcesso(
  status: status,
  onboardingVisto: onboardingVisto,
).ref();
ref.execute();
```


### SalvarPerfilEsportivoPrimeiroAcesso
#### Required Arguments
```dart
String nome = ...;
String apelido = ...;
String email = ...;
String cidade = ...;
String posicaoPrincipal = ...;
String peDominante = ...;
int nivelTecnicoInicial = ...;
String tipoJogador = ...;
int overall = ...;
String nivelCarta = ...;
BoraConnector.instance.salvarPerfilEsportivoPrimeiroAcesso(
  nome: nome,
  apelido: apelido,
  email: email,
  cidade: cidade,
  posicaoPrincipal: posicaoPrincipal,
  peDominante: peDominante,
  nivelTecnicoInicial: nivelTecnicoInicial,
  tipoJogador: tipoJogador,
  overall: overall,
  nivelCarta: nivelCarta,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SalvarPerfilEsportivoPrimeiroAcesso, we created `SalvarPerfilEsportivoPrimeiroAcessoBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder {
  ...
   SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder telefone(String? t) {
   _telefone.value = t;
   return this;
  }
  SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder fotoUrl(String? t) {
   _fotoUrl.value = t;
   return this;
  }
  SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder numeroCamisa(int? t) {
   _numeroCamisa.value = t;
   return this;
  }
  SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder estilosDeJogo(List<String>? t) {
   _estilosDeJogo.value = t;
   return this;
  }

  ...
}
BoraConnector.instance.salvarPerfilEsportivoPrimeiroAcesso(
  nome: nome,
  apelido: apelido,
  email: email,
  cidade: cidade,
  posicaoPrincipal: posicaoPrincipal,
  peDominante: peDominante,
  nivelTecnicoInicial: nivelTecnicoInicial,
  tipoJogador: tipoJogador,
  overall: overall,
  nivelCarta: nivelCarta,
)
.telefone(telefone)
.fotoUrl(fotoUrl)
.numeroCamisa(numeroCamisa)
.estilosDeJogo(estilosDeJogo)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SalvarPerfilEsportivoPrimeiroAcessoData, SalvarPerfilEsportivoPrimeiroAcessoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BoraConnector.instance.salvarPerfilEsportivoPrimeiroAcesso(
  nome: nome,
  apelido: apelido,
  email: email,
  cidade: cidade,
  posicaoPrincipal: posicaoPrincipal,
  peDominante: peDominante,
  nivelTecnicoInicial: nivelTecnicoInicial,
  tipoJogador: tipoJogador,
  overall: overall,
  nivelCarta: nivelCarta,
);
SalvarPerfilEsportivoPrimeiroAcessoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String nome = ...;
String apelido = ...;
String email = ...;
String cidade = ...;
String posicaoPrincipal = ...;
String peDominante = ...;
int nivelTecnicoInicial = ...;
String tipoJogador = ...;
int overall = ...;
String nivelCarta = ...;

final ref = BoraConnector.instance.salvarPerfilEsportivoPrimeiroAcesso(
  nome: nome,
  apelido: apelido,
  email: email,
  cidade: cidade,
  posicaoPrincipal: posicaoPrincipal,
  peDominante: peDominante,
  nivelTecnicoInicial: nivelTecnicoInicial,
  tipoJogador: tipoJogador,
  overall: overall,
  nivelCarta: nivelCarta,
).ref();
ref.execute();
```


### SalvarPerfilTecnicoPrimeiroAcesso
#### Required Arguments
```dart
int nivelTecnicoInicial = ...;
String tipoJogador = ...;
BoraConnector.instance.salvarPerfilTecnicoPrimeiroAcesso(
  nivelTecnicoInicial: nivelTecnicoInicial,
  tipoJogador: tipoJogador,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SalvarPerfilTecnicoPrimeiroAcesso, we created `SalvarPerfilTecnicoPrimeiroAcessoBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SalvarPerfilTecnicoPrimeiroAcessoVariablesBuilder {
  ...
   SalvarPerfilTecnicoPrimeiroAcessoVariablesBuilder estilosDeJogo(List<String>? t) {
   _estilosDeJogo.value = t;
   return this;
  }

  ...
}
BoraConnector.instance.salvarPerfilTecnicoPrimeiroAcesso(
  nivelTecnicoInicial: nivelTecnicoInicial,
  tipoJogador: tipoJogador,
)
.estilosDeJogo(estilosDeJogo)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SalvarPerfilTecnicoPrimeiroAcessoData, SalvarPerfilTecnicoPrimeiroAcessoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BoraConnector.instance.salvarPerfilTecnicoPrimeiroAcesso(
  nivelTecnicoInicial: nivelTecnicoInicial,
  tipoJogador: tipoJogador,
);
SalvarPerfilTecnicoPrimeiroAcessoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
int nivelTecnicoInicial = ...;
String tipoJogador = ...;

final ref = BoraConnector.instance.salvarPerfilTecnicoPrimeiroAcesso(
  nivelTecnicoInicial: nivelTecnicoInicial,
  tipoJogador: tipoJogador,
).ref();
ref.execute();
```


### SalvarSkillsPrimeiroAcesso
#### Required Arguments
```dart
String id = ...;
int ritmo = ...;
int finalizacao = ...;
int passe = ...;
int drible = ...;
int defesa = ...;
int fisico = ...;
int reflexo = ...;
int posicionamento = ...;
int saidaBola = ...;
int agilidade = ...;
int overall = ...;
String nivelCarta = ...;
BoraConnector.instance.salvarSkillsPrimeiroAcesso(
  id: id,
  ritmo: ritmo,
  finalizacao: finalizacao,
  passe: passe,
  drible: drible,
  defesa: defesa,
  fisico: fisico,
  reflexo: reflexo,
  posicionamento: posicionamento,
  saidaBola: saidaBola,
  agilidade: agilidade,
  overall: overall,
  nivelCarta: nivelCarta,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<SalvarSkillsPrimeiroAcessoData, SalvarSkillsPrimeiroAcessoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BoraConnector.instance.salvarSkillsPrimeiroAcesso(
  id: id,
  ritmo: ritmo,
  finalizacao: finalizacao,
  passe: passe,
  drible: drible,
  defesa: defesa,
  fisico: fisico,
  reflexo: reflexo,
  posicionamento: posicionamento,
  saidaBola: saidaBola,
  agilidade: agilidade,
  overall: overall,
  nivelCarta: nivelCarta,
);
SalvarSkillsPrimeiroAcessoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
int ritmo = ...;
int finalizacao = ...;
int passe = ...;
int drible = ...;
int defesa = ...;
int fisico = ...;
int reflexo = ...;
int posicionamento = ...;
int saidaBola = ...;
int agilidade = ...;
int overall = ...;
String nivelCarta = ...;

final ref = BoraConnector.instance.salvarSkillsPrimeiroAcesso(
  id: id,
  ritmo: ritmo,
  finalizacao: finalizacao,
  passe: passe,
  drible: drible,
  defesa: defesa,
  fisico: fisico,
  reflexo: reflexo,
  posicionamento: posicionamento,
  saidaBola: saidaBola,
  agilidade: agilidade,
  overall: overall,
  nivelCarta: nivelCarta,
).ref();
ref.execute();
```


### SalvarCartinhaPrimeiroAcesso
#### Required Arguments
```dart
String id = ...;
String nome = ...;
String posicao = ...;
String peDominante = ...;
int overall = ...;
String nivelCarta = ...;
int ritmo = ...;
int finalizacao = ...;
int passe = ...;
int drible = ...;
int defesa = ...;
int fisico = ...;
int reflexo = ...;
int posicionamento = ...;
int saidaBola = ...;
int agilidade = ...;
int jogos = ...;
int gols = ...;
int assistencias = ...;
int vitorias = ...;
double notaMedia = ...;
BoraConnector.instance.salvarCartinhaPrimeiroAcesso(
  id: id,
  nome: nome,
  posicao: posicao,
  peDominante: peDominante,
  overall: overall,
  nivelCarta: nivelCarta,
  ritmo: ritmo,
  finalizacao: finalizacao,
  passe: passe,
  drible: drible,
  defesa: defesa,
  fisico: fisico,
  reflexo: reflexo,
  posicionamento: posicionamento,
  saidaBola: saidaBola,
  agilidade: agilidade,
  jogos: jogos,
  gols: gols,
  assistencias: assistencias,
  vitorias: vitorias,
  notaMedia: notaMedia,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SalvarCartinhaPrimeiroAcesso, we created `SalvarCartinhaPrimeiroAcessoBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SalvarCartinhaPrimeiroAcessoVariablesBuilder {
  ...
   SalvarCartinhaPrimeiroAcessoVariablesBuilder apelido(String? t) {
   _apelido.value = t;
   return this;
  }
  SalvarCartinhaPrimeiroAcessoVariablesBuilder fotoUrl(String? t) {
   _fotoUrl.value = t;
   return this;
  }
  SalvarCartinhaPrimeiroAcessoVariablesBuilder numeroCamisa(int? t) {
   _numeroCamisa.value = t;
   return this;
  }

  ...
}
BoraConnector.instance.salvarCartinhaPrimeiroAcesso(
  id: id,
  nome: nome,
  posicao: posicao,
  peDominante: peDominante,
  overall: overall,
  nivelCarta: nivelCarta,
  ritmo: ritmo,
  finalizacao: finalizacao,
  passe: passe,
  drible: drible,
  defesa: defesa,
  fisico: fisico,
  reflexo: reflexo,
  posicionamento: posicionamento,
  saidaBola: saidaBola,
  agilidade: agilidade,
  jogos: jogos,
  gols: gols,
  assistencias: assistencias,
  vitorias: vitorias,
  notaMedia: notaMedia,
)
.apelido(apelido)
.fotoUrl(fotoUrl)
.numeroCamisa(numeroCamisa)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SalvarCartinhaPrimeiroAcessoData, SalvarCartinhaPrimeiroAcessoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BoraConnector.instance.salvarCartinhaPrimeiroAcesso(
  id: id,
  nome: nome,
  posicao: posicao,
  peDominante: peDominante,
  overall: overall,
  nivelCarta: nivelCarta,
  ritmo: ritmo,
  finalizacao: finalizacao,
  passe: passe,
  drible: drible,
  defesa: defesa,
  fisico: fisico,
  reflexo: reflexo,
  posicionamento: posicionamento,
  saidaBola: saidaBola,
  agilidade: agilidade,
  jogos: jogos,
  gols: gols,
  assistencias: assistencias,
  vitorias: vitorias,
  notaMedia: notaMedia,
);
SalvarCartinhaPrimeiroAcessoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String nome = ...;
String posicao = ...;
String peDominante = ...;
int overall = ...;
String nivelCarta = ...;
int ritmo = ...;
int finalizacao = ...;
int passe = ...;
int drible = ...;
int defesa = ...;
int fisico = ...;
int reflexo = ...;
int posicionamento = ...;
int saidaBola = ...;
int agilidade = ...;
int jogos = ...;
int gols = ...;
int assistencias = ...;
int vitorias = ...;
double notaMedia = ...;

final ref = BoraConnector.instance.salvarCartinhaPrimeiroAcesso(
  id: id,
  nome: nome,
  posicao: posicao,
  peDominante: peDominante,
  overall: overall,
  nivelCarta: nivelCarta,
  ritmo: ritmo,
  finalizacao: finalizacao,
  passe: passe,
  drible: drible,
  defesa: defesa,
  fisico: fisico,
  reflexo: reflexo,
  posicionamento: posicionamento,
  saidaBola: saidaBola,
  agilidade: agilidade,
  jogos: jogos,
  gols: gols,
  assistencias: assistencias,
  vitorias: vitorias,
  notaMedia: notaMedia,
).ref();
ref.execute();
```

