import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/state/request_state.dart';
import '../../../core/state/safe_emit.dart';
import '../data/repo/experience_repo.dart';
import 'experience_states.dart';

class ExperienceCubit extends Cubit<ExperienceStates>
    with SafeEmit<ExperienceStates> {
  final ExperienceRepo _repo;
  ExperienceCubit(this._repo) : super(const ExperienceStates());

  Future<void> loadExperience() async {
    safeEmit(state.copyWith(experienceState: const RequestState.isLoading()));
    try {
      safeEmit(
        state.copyWith(
          experienceState: RequestState.isSuccess(await _repo.loadExperience()),
        ),
      );
    } catch (e) {
      safeEmit(
        state.copyWith(experienceState: RequestState.isError(e.toString())),
      );
    }
  }
}
