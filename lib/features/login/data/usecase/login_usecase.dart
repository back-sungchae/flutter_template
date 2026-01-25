import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_provider.dart';
import '../models/login_model.dart';

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final client = ref.read(dioProvider);
  return LoginUseCase(client);
});

class LoginUseCase {
  final HttpClient client;

  LoginUseCase(this.client);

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
