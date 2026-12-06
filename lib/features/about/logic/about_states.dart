import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../core/state/request_state.dart';
import '../data/model/about_model.dart';

part 'about_states.freezed.dart';

@freezed
abstract class AboutStates with _$AboutStates {
  const factory AboutStates({
    @Default(RequestState<AboutModel>.isInitial())
    RequestState<AboutModel> aboutState,
  }) = _AboutStates;
}
