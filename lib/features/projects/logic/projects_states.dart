import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../core/state/request_state.dart';
import '../data/model/projects_model.dart';

part 'projects_states.freezed.dart';

@freezed
abstract class ProjectsStates with _$ProjectsStates {
  const factory ProjectsStates({
    @Default(RequestState<ProjectsModel>.isInitial())
    RequestState<ProjectsModel> projectsState,
  }) = _ProjectsStates;
}
