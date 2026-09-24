import 'package:flutter_riverpod/flutter_riverpod.dart';

extension ProviderNotifierCompat<T> on Provider<T> {
  Provider<T> get notifier => this;
}
