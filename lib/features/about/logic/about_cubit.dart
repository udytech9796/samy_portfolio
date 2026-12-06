import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/state/request_state.dart';
import '../../../core/state/safe_emit.dart';
import '../data/repo/about_repo.dart';
import 'about_states.dart';

class AboutCubit extends Cubit<AboutStates> with SafeEmit<AboutStates> {
  final AboutRepo _repo;
  AboutCubit(this._repo) : super(const AboutStates());

  Future<void> loadAbout() async {
    safeEmit(state.copyWith(aboutState: const RequestState.isLoading()));
    try {
      safeEmit(
        state.copyWith(
          aboutState: RequestState.isSuccess(await _repo.loadAbout()),
        ),
      );
    } catch (e) {
      safeEmit(state.copyWith(aboutState: RequestState.isError(e.toString())));
    }
  }
}
