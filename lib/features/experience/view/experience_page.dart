import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/di.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../logic/experience_cubit.dart';
import '../logic/experience_states.dart';
import 'widgets/experience_card.dart';

class ExperiencePage extends StatelessWidget {
  final bool isMobile;
  const ExperiencePage({super.key, this.isMobile = false});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BlocProvider(
      create: (_) => getIt<ExperienceCubit>()..loadExperience(),
      child: BlocBuilder<ExperienceCubit, ExperienceStates>(
        builder: (context, state) {
          if (state.experienceState.isError) return ErrorText(l.loadFailed);
          final model = state.experienceState.data;
          if (model == null) return const LoadingWidget();
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            child: FeatureWidget(
              title: l.professionalExperience,
              isSubTitle: false,
              child: Column(
                children: [
                  for (final e in model.experience)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: ExperienceCard(experience: e, isMobile: isMobile),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
