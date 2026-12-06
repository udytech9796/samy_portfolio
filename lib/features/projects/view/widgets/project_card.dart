import 'package:flutter/material.dart';
import '../../../../core/helpers/methods.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../core/widgets/section_decorations.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/model/projects_model.dart';
import 'container_image.dart';

/// Full-width highlight card: cover on the start side, details beside it.
/// Falls back to a stacked layout on narrow screens.
class ProjectCard extends StatelessWidget {
  final Projects project;
  const ProjectCard({super.key, required this.project});

  /// Icons available to `icon` in projects.json (keeps icon tree-shaking).
  static const Map<String, IconData> icons = {
    'description': Icons.description_outlined,
    'account_tree': Icons.account_tree_outlined,
    'insights': Icons.insights_outlined,
    'school': Icons.school_outlined,
    'assessment': Icons.assessment_outlined,
    'groups': Icons.groups_outlined,
    'gavel': Icons.gavel_outlined,
    'trending_up': Icons.trending_up,
  };

  /// Below this width the card stacks the cover above the details.
  static const double _horizontalBreakpoint = 600;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = constraints.maxWidth >= _horizontalBreakpoint;
        final imageWidth = (constraints.maxWidth * 0.32).clamp(200.0, 340.0);
        return Container(
          width: double.infinity,
          decoration: getBorderStyle(context),
          child: horizontal
              ? IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        width: imageWidth,
                        child: _cover(
                          height: double.infinity,
                          radius: const BorderRadiusDirectional.horizontal(
                            start: Radius.circular(18),
                          ).resolve(Directionality.of(context)),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: _details(context),
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _cover(
                      height: project.imageUrl.isEmpty ? 120 : 200,
                      radius: const BorderRadius.vertical(
                        top: Radius.circular(18),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: _details(context),
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _cover({required double height, required BorderRadius radius}) {
    return ContainerImage(
      imageUrl: project.imageUrl,
      fallbackText: project.projectName,
      fallbackIcon: icons[project.icon],
      height: height,
      borderRadius: radius,
    );
  }

  Widget _details(BuildContext context) {
    final l = AppLocalizations.of(context);
    final hasButtons = project.links.isNotEmpty || project.inProgress;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          project.projectName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppText.cardTitle(),
        ),
        const SizedBox(height: 12),
        BulletList(project.information),
        if (hasButtons) ...[
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              if (project.links.isEmpty)
                SizedBox(width: 180, child: CustomButton(label: l.workingOnIt))
              else
                for (final link in project.links)
                  SizedBox(
                    width: 180,
                    child: CustomButton(
                      label: link.label,
                      onTap: () => openInNewTab(link.url),
                    ),
                  ),
            ],
          ),
        ],
      ],
    );
  }
}
