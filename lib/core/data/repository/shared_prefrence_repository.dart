import 'dart:convert';
import 'package:brain_storm/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum dataType {
  STRING,
  INT,
  BOOL,
  DOUBLE,
  LISTSTRING,
}

class SharedPrfrenceRepository {
  SharedPreferences pref = prefs;
  String PREF_FIRST_LUNCH = 'first_lunch';
  String PREF_LOGGED_IN = 'logged_in';
  String PREF_LOGIN_INFO = 'login_info';
  String keyToken = "auth_token";

  String keyUserId = "userId";
  String PREF_APP_LANG = 'app_language';

  void setFirstLunch(bool value) {
    setPrefrence(type: dataType.BOOL, key: PREF_FIRST_LUNCH, value: value);
  }

  void setLoggedIn(bool value) {
    setPrefrence(type: dataType.BOOL, key: PREF_LOGGED_IN, value: value);
  }

  void setLoggedInfo(List<String> value) {
    setPrefrence(type: dataType.LISTSTRING, key: PREF_LOGIN_INFO, value: value);
  }

  bool getFirstLunch() {
    if (pref.containsKey(PREF_FIRST_LUNCH)) {
      return getPrefrnce(PREF_FIRST_LUNCH);
    } else
      return true;
  }

  bool getLoggedIn() {
    if (pref.containsKey(PREF_LOGGED_IN)) {
      return getPrefrnce(PREF_LOGGED_IN);
    } else
      return false;
  }

  List<String> getLoggedInfo() {
    if (pref.containsKey(PREF_LOGIN_INFO)) {
      List<Object?> result = getPrefrnce(PREF_LOGIN_INFO);
      List<String> info = [];
      result.forEach((element) {
        info.add(element.toString());
      });
      return info;
    } else
      return [];
  }

  Future<void> setHasVotedForPuzzle(int puzzleId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("has_voted_$puzzleId", true);
  }

  Future<bool> getHasVotedForPuzzle(int puzzleId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("has_voted_$puzzleId") ?? false;
  }

  Future<void> clearAllVotes() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((key) => key.startsWith("has_voted_"));
    for (var key in keys) {
      await prefs.remove(key);
    }
  }

  void setToken(String token) async {
    setPrefrence(type: dataType.STRING, key: keyToken, value: token);
  }

  String getToken() {
    if (pref.containsKey(keyToken)) {
      return getPrefrnce(keyToken);
    } else
      return "";
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyToken);
  }

  Future<void> setUserId(int userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(keyUserId, userId);
  }

  Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(keyUserId);
  }

  Future<void> removeUserId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyUserId);
  }

  setPrefrence(
      {required String key,
      required dataType type,
      required dynamic value}) async {
    switch (type) {
      case dataType.STRING:
        await prefs.setString(key, value);
        break;
      case dataType.INT:
        await prefs.setInt(key, value);
        break;
      case dataType.BOOL:
        await prefs.setBool(key, value);
        break;
      case dataType.DOUBLE:
        await prefs.setDouble(key, value);
        break;
      case dataType.LISTSTRING:
        await prefs.setStringList(key, value);
        break;
    }
  }

  dynamic getPrefrnce(String key) {
    return pref.get(key);
  }
  Future<void> logout() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove(PREF_LOGGED_IN);
  await prefs.remove(PREF_LOGIN_INFO);
  await prefs.remove(keyToken);
  await prefs.remove(keyUserId);
}

}
