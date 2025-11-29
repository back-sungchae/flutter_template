// lib/core/storage/token_store_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'token_store.dart';

final tokenStoreProvider = Provider<TokenStore>((ref) {
  return TokenStore();
});