import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/data_connect_config.dart';

final boraDataConnectProvider = Provider<FirebaseDataConnect>((ref) {
  return DataConnectConfig.boraDataConnect;
});

final firebaseMessagingProvider = Provider<FirebaseMessaging>((ref) {
  return FirebaseMessaging.instance;
});

final firebaseStorageProvider = Provider<FirebaseStorage>((ref) {
  return FirebaseStorage.instance;
});
