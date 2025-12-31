import 'package:mittens/features/auth/domain/repositories/token_repository.dart';

import '../datasources/token_local_data_source.dart';

class TokenRepositoryImpl implements TokenRepository {
  final TokenLocalDataSource localDataSource;

  TokenRepositoryImpl({required this.localDataSource});

  @override
  Future<void> clearToken() async {
    await localDataSource.clearToken();
  }

  @override
  String? getToken() {
    return localDataSource.getToken();
  }

  @override
  Future<void> saveToken(String token) {
    return localDataSource.saveToken(token);
  }
}
