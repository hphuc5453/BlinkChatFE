import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvironmentHelper {
  static final EnvironmentHelper _singleton = EnvironmentHelper._();

  factory EnvironmentHelper() => _singleton;

  EnvironmentHelper._();

  final sendBirdAppId = dotenv.env['SENDBIRD_APP_ID'];
}