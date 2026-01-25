import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_provider.dart';
import '../models/test_model.dart';

final TestUseCaseProvider = Provider<TestUseCase>((ref) {
  final client = ref.read(dioProvider);
  return TestUseCase(client);
});

class TestUseCase {
  final HttpClient client;

  TestUseCase(this.client);

  Future<TestModel> login(String email, String password) async {
    final response = await client.post(
      "/user/login",
      data: {"email": email, "password": password},
    );

    return TestModel.fromJson(response.data);
  }
}
