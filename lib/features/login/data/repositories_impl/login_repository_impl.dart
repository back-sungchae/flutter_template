import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/login_entity.dart';
import '../../domain/repositories/login_repository.dart';
import '../datasource/login_datasource.dart';

final loginRepositoryImplProvider = Provider<LoginRepository>((ref) {
  final ds = ref.read(loginRemoteDataSourceProvider);
  return LoginRepositoryImpl(ds);
});

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource dataSource;

  LoginRepositoryImpl(this.dataSource);

  @override
  Future<LoginEntity> login(String email, String password) {
    return dataSource.login(email, password);
  }
}
