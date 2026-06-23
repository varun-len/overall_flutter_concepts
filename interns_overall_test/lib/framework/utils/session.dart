import 'package:hive_flutter/adapters.dart';
import 'package:interns_overall_test/ui/utils/app_constants.dart';

const String keyUserToken = 'keyUserToken';
const String keySwitchStatus = 'keySwitchStatus';

class Session {
  Session._();

  // Use a getter to ensure the box is accessed after it's opened in main()
  static Box get _sessionBox => Hive.box(AppConstants.strUserBox);

  static String get getUserToken => (_sessionBox.get(keyUserToken) ?? '');

  static set setUserToken(String value) => (saveLocalData(keyUserToken, value));

  static bool get getSwitchStatus => (_sessionBox.get(keySwitchStatus) ?? true);

  static set setSwitchStatus(bool value) => (saveLocalData(keySwitchStatus, value));

  static saveLocalData(String key, value){
    _sessionBox.put(key, value);
  }
}
