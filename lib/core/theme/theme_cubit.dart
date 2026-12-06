import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../helpers/local_store.dart';
import '../state/safe_emit.dart';

/// Light by default; the visitor's choice is remembered in the browser.
class ThemeCubit extends Cubit<Brightness> with SafeEmit<Brightness> {
  static const _key = 'theme';

  ThemeCubit()
    : super(readLocal(_key) == 'dark' ? Brightness.dark : Brightness.light);

  bool get isDark => state == Brightness.dark;

  void toggle() {
    final next = isDark ? Brightness.light : Brightness.dark;
    writeLocal(_key, next.name);
    safeEmit(next);
  }
}
