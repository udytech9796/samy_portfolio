import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/state/safe_emit.dart';
import 'home_states.dart';

/// Lazy singleton: keeps the selected tab across desktop/mobile switches.
class HomeCubit extends Cubit<HomeStates> with SafeEmit<HomeStates> {
  HomeCubit() : super(const HomeStates());

  void changeTabBarIndex(int index) {
    if (index != state.currentTabIndex) {
      safeEmit(state.copyWith(currentTabIndex: index));
    }
  }
}
