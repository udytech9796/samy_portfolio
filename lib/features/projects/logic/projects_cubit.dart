import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/state/request_state.dart';
import '../../../core/state/safe_emit.dart';
import '../data/repo/projects_repo.dart';
import 'projects_states.dart';

class ProjectsCubit extends Cubit<ProjectsStates>
    with SafeEmit<ProjectsStates> {
  final ProjectsRepo _repo;
  ProjectsCubit(this._repo) : super(const ProjectsStates());

  Future<void> loadProjects() async {
    safeEmit(state.copyWith(projectsState: const RequestState.isLoading()));
    try {
      safeEmit(
        state.copyWith(
          projectsState: RequestState.isSuccess(await _repo.loadProjects()),
        ),
      );
    } catch (e) {
      safeEmit(
        state.copyWith(projectsState: RequestState.isError(e.toString())),
      );
    }
  }
}
