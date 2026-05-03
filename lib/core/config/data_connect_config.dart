import 'package:firebase_data_connect/firebase_data_connect.dart';

class DataConnectConfig {
  const DataConnectConfig._();

  static ConnectorConfig get boraConnectorConfig {
    return ConnectorConfig(
      'southamerica-east1',
      'bora',
      'bora-jogo',
    );
  }

  static FirebaseDataConnect get boraDataConnect {
    return FirebaseDataConnect.instanceFor(
      connectorConfig: boraConnectorConfig,
      cacheSettings: CacheSettings(
        maxAge: Duration.zero,
        storage: CacheStorage.memory,
      ),
      sdkType: CallerSDKType.generated,
    );
  }
}
