import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/di.dart';
import '../../../core/helpers/methods.dart';
import '../../../core/widgets/app_text.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../core/widgets/section_decorations.dart';
import '../../../l10n/app_localizations.dart';
import '../logic/about_cubit.dart';
import '../logic/about_states.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BlocProvider(
      create: (_) => getIt<AboutCubit>()..loadAbout(),
      child: BlocBuilder<AboutCubit, AboutStates>(
        builder: (context, state) {
          if (state.aboutState.isError) return ErrorText(l.loadFailed);
          final about = state.aboutState.data;
          if (about == null) return const LoadingWidget();
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FeatureWidget(
                  title: l.professionalSummary,
                  isSubTitle: false,
                  child: BulletList(about.about),
                ),
                if (about.skillGroups.isNotEmpty) ...[
                  const DividerWidget(inset: true),
                  FeatureWidget(
                    title: l.coreSkills,
                    isSubTitle: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        for (final (i, group) in about.skillGroups.indexed) ...[
                          if (i > 0) const SizedBox(height: 16),
                          FeatureWidget(
                            title: group.title,
                            child: ChipWrap(group.items),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                if (about.education.isNotEmpty) ...[
                  const DividerWidget(inset: true),
                  FeatureWidget(
                    title: l.education,
                    isSubTitle: false,
                    fontSize: 22,
                    child: Column(
                      children: [
                        for (final (i, edu) in about.education.indexed) ...[
                          if (i > 0) const SizedBox(height: 16),
                          Container(
                            width: double.infinity,
                            decoration: getBorderStyle(context),
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InitialsBox(
                                  edu.initials ?? initialsOf(edu.title),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      for (final (j, line) in [
                                        edu.title,
                                        edu.location,
                                        edu.year,
                                      ].where((s) => s.isNotEmpty).indexed) ...[
                                        if (j > 0) const SizedBox(height: 10),
                                        Text(
                                          line,
                                          style: AppText.subSectionTitle(),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                if (about.courses.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  FeatureWidget(
                    title: l.courses,
                    isSubTitle: false,
                    child: BulletList(about.courses),
                  ),
                ],
                if (about.languages.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  FeatureWidget(
                    title: l.languages,
                    isSubTitle: false,
                    child: Container(
                      width: double.infinity,
                      decoration: getBorderStyle(context),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final lang in about.languages)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Text(
                                '${lang.language} : ${lang.level}',
                                style: AppText.subSectionTitle(),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (about.interests.isNotEmpty) ...[
                  const DividerWidget(inset: true),
                  FeatureWidget(
                    title: l.personalInterests,
                    isSubTitle: false,
                    child: ChipWrap(about.interests),
                  ),
                ],
                const SizedBox(height: 12),
              ],
            ),
          );
        },
      ),
    );
  }
}
