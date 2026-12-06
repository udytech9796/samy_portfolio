import 'package:flutter/material.dart';
import '../../../../core/helpers/methods.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/colors.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../core/widgets/section_decorations.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/model/experience_model.dart';

class ExperienceCard extends StatelessWidget {
  final Experience experience;
  final bool isMobile;
  const ExperienceCard({
    super.key,
    required this.experience,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final e = experience;
    final dates = '${e.dateFrom} - ${e.dateTo}';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: getBorderStyle(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMobile) ...[
            InitialsBox(initialsOf(e.company, max: 1)),
            const SizedBox(width: 20),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        e.jobTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.cardTitle(),
                      ),
                    ),
                    // Fixed: derived from dateTo/isCurrent (blueprint §8.1).
                    if (e.isCurrent) ...[
                      const SizedBox(width: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: Text(l.current, style: AppText.badge()),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                _MetaRow(icon: Icons.work, text: e.company),
                const SizedBox(height: 10),
                if (isMobile) ...[
                  _MetaRow(icon: Icons.access_time, text: dates),
                  const SizedBox(height: 10),
                  _MetaRow(icon: Icons.location_on, text: e.location),
                ] else
                  Wrap(
                    spacing: 30,
                    runSpacing: 10,
                    children: [
                      _MetaRow(
                        icon: Icons.location_on,
                        text: e.location,
                        shrink: true,
                      ),
                      _MetaRow(
                        icon: Icons.access_time,
                        text: dates,
                        shrink: true,
                      ),
                    ],
                  ),
                if (e.skills.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  FeatureWidget(
                    title: l.keyResponsibilities,
                    // 2-line cap on desktop only; narrow screens show the full text.
                    child: BulletList(e.skills, maxLines: isMobile ? null : 2),
                  ),
                ],
                if (e.technology.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  FeatureWidget(
                    title: l.technologyUsed,
                    child: ChipWrap(e.technology),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool shrink;
  const _MetaRow({required this.icon, required this.text, this.shrink = false});

  @override
  Widget build(BuildContext context) {
    final label = Text(text, style: AppText.meta());
    return Row(
      mainAxisSize: shrink ? MainAxisSize.min : MainAxisSize.max,
      children: [
        Icon(icon, color: AppColors.textSecondary, size: 18),
        const SizedBox(width: 6),
        shrink ? Flexible(child: label) : Expanded(child: label),
      ],
    );
  }
}
