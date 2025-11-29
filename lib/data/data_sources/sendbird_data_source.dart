import 'dart:convert';

import 'package:sendbird_sdk/sdk/sendbird_sdk_api.dart';

import '../../core/helpers/environment_helper.dart';

class SendbirdDataSource {
  SendbirdDataSource._internal();

  static final SendbirdDataSource _instance = SendbirdDataSource._internal();

  factory SendbirdDataSource() => _instance;

  final EnvironmentHelper environmentHelper = EnvironmentHelper();

  Future<void> connect(String userId) async {
    try {
      final sendbird = SendbirdSdk(appId: environmentHelper.sendBirdAppId!);
      print("xxxxxxxxx ${environmentHelper.sendBirdAppId!} - $userId");
      await sendbird.connect(userId);
    } catch (e) {
      print('connect: ERROR: $e');
      rethrow;
    }
  }
}