import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/auth_state.dart';
import '../../data/models/test_model.dart';
import '../../data/usecase/test_usecase.dart';

class TestState {
  final bool isLoading;
  final TestModel? user;
  final String? error;

  TestState({this.isLoading = false, this.user, this.error});

  TestState copyWith({bool? isLoading, TestModel? user, String? error}) {
    return TestState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error,
    );
  }
}

final loginProvider = StateNotifierProvider<LoginNotifier, TestState>((ref) {
  final usecase = ref.read(TestUseCaseProvider);
  return LoginNotifier(ref, usecase);
});

class LoginNotifier extends StateNotifier<TestState> {
  final Ref ref;
  final TestUseCase usecase;

  LoginNotifier(this.ref, this.usecase) : super(TestState());

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final result = await usecase.login(email, password);
      ref.read(authStateProvider.notifier).state = AuthStatus.authenticated;
      state = state.copyWith(isLoading: false, user: result);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
