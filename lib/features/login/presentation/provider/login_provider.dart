import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/repositories/login_repository.dart';
import '../../../login/data/repositories_impl/login_repository_impl.dart';

class LoginState {
  final bool isLoading;
  final LoginEntity? user;
  final String? error;

  LoginState({
    this.isLoading = false,
    this.user,
    this.error,
  });

  LoginState copyWith({
    bool? isLoading,
    LoginEntity? user,
    String? error,
  }) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error,
    );
  }
}

final loginProvider = StateNotifierProvider<LoginNotifier, LoginState>((ref) {
  final repo = ref.read(loginRepositoryImplProvider);
  final usecase = LoginUseCase(repo);
  return LoginNotifier(usecase);
});

class LoginNotifier extends StateNotifier<LoginState> {
  final LoginUseCase loginUseCase;

  LoginNotifier(this.loginUseCase) : super(LoginState());

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final result = await loginUseCase(email, password);
      state = state.copyWith(isLoading: false, user: result);
    } catch (e) {
      state =
          state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
