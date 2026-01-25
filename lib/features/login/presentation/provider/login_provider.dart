import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/auth_state.dart';
import '../../data/usecase/login_usecase.dart';
import '../../data/models/login_model.dart';

class LoginState {
  final bool isLoading;
  final LoginModel? user;
  final String? error;

  LoginState({this.isLoading = false, this.user, this.error});

  LoginState copyWith({bool? isLoading, LoginModel? user, String? error}) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error,
    );
  }
}

final loginProvider = StateNotifierProvider<LoginNotifier, LoginState>((ref) {
  final usecase = ref.read(loginUseCaseProvider);
  return LoginNotifier(ref, usecase);
});

class LoginNotifier extends StateNotifier<LoginState> {
  final Ref ref;
  final LoginUseCase usecase;

  LoginNotifier(this.ref, this.usecase) : super(LoginState());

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
