import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/di.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../logic/projects_cubit.dart';
import '../logic/projects_states.dart';
import 'widgets/project_card.dart';

class ProjectPage extends StatelessWidget {
  const ProjectPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BlocProvider(
      create: (_) => getIt<ProjectsCubit>()..loadProjects(),
      child: BlocBuilder<ProjectsCubit, ProjectsStates>(
        builder: (context, state) {
          if (state.projectsState.isError) return ErrorText(l.loadFailed);
          final model = state.projectsState.data;
          if (model == null) return const LoadingWidget();
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 16),
            itemCount: model.projects.length,
            separatorBuilder: (_, _) => const SizedBox(height: 24),
            itemBuilder: (_, i) => ProjectCard(project: model.projects[i]),
          );
        },
      ),
    );
  }
}
