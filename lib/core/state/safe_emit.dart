import 'package:flutter_bloc/flutter_bloc.dart';

/// Emits only while the cubit is still open (avoids "emit after close" errors).
mixin SafeEmit<S> on Cubit<S> {
  void safeEmit(S state) {
    if (!isClosed) emit(state);
  }
}
