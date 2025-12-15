import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../models/login_model.dart';

final loginRemoteDataSourceProvider = Provider<LoginRemoteDataSource>((ref) {
  final client = ref.read(dioProvider);
  return LoginRemoteDataSourceImpl(client);
});

abstract class LoginRemoteDataSource {
  Future<LoginModel> login(String email, String password);
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  final HttpClient client;

  LoginRemoteDataSourceImpl(this.client);

  @override
  Future<LoginModel> login(String email, String password) async {
    final response = await client.post(
      "/user/login",
      data: {
        "email": email,
        "password": password,
      },
    );

    return LoginModel.fromJson(response.data);
  }
}

