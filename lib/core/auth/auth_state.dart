import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthStatus {
  authenticated,
  unauthenticated,
}

final authStateProvider = StateProvider<AuthStatus>((ref) {
  return AuthStatus.unauthenticated;
});
