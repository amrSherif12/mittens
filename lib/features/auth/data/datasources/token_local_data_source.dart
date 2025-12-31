import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class TokenLocalDataSource {
  Future<void> saveToken(String token);
  Future<void> clearToken();
  String? getToken();
}

class TokenLocalDataSourceImpl implements TokenLocalDataSource {
  final SharedPreferences prefs;

  TokenLocalDataSourceImpl({required this.prefs});

  @override
  Future<Unit> clearToken() async {
    await prefs.remove('token');
    return unit;
  }

  @override
  Future<Unit> saveToken(String token) async {
    await prefs.setString('token', token);
    return unit;
  }

  @override
  String? getToken() {
    return prefs.getString('token');
  }
}
