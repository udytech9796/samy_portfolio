import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/state/request_state.dart';
import '../../../core/state/safe_emit.dart';
import '../data/repo/sidebar_repo.dart';
import 'sidebar_states.dart';

class SidebarCubit extends Cubit<SidebarStates> with SafeEmit<SidebarStates> {
  final SidebarRepo _repo;
  SidebarCubit(this._repo) : super(const SidebarStates());

  Future<void> loadPersonalInfo() async {
    safeEmit(state.copyWith(personalInfoState: const RequestState.isLoading()));
    try {
      final data = await _repo.loadPersonalInfo();
      safeEmit(state.copyWith(personalInfoState: RequestState.isSuccess(data)));
    } catch (e) {
      safeEmit(
        state.copyWith(personalInfoState: RequestState.isError(e.toString())),
      );
    }
  }

  void downloadCV() {
    final info = state.personalInfoState.data;
    if (info != null) _repo.downloadCV(info);
  }
}
