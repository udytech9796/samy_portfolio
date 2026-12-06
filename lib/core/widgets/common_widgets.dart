import 'package:flutter/material.dart';
import 'app_text.dart';
import 'colors.dart';
import 'section_decorations.dart';

class LoadingWidget extends StatelessWidget {
  final double size;
  const LoadingWidget({super.key, this.size = 28});

  @override
  Widget build(BuildContext context) => Center(
    child: SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: 2.5,
        color: AppColors.textSecondary,
      ),
    ),
  );
}

class ErrorText extends StatelessWidget {
  final String message;
  const ErrorText(this.message, {super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: AppText.body().copyWith(color: AppColors.error),
      ),
    ),
  );
}

/// Section with a title and indented content.
class FeatureWidget extends StatelessWidget {
  final String title;
  final Widget child;
  final bool isSubTitle;
  final double? fontSize;

  const FeatureWidget({
    super.key,
    required this.title,
    required this.child,
    this.isSubTitle = true,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (isSubTitle) ...[
              Icon(Icons.circle, size: 10, color: AppColors.accent),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                title,
                style: isSubTitle
                    ? AppText.subSectionTitle()
                    : AppText.sectionTitle(fontSize ?? 20),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 20),
          child: child,
        ),
      ],
    );
  }
}

class BulletText extends StatelessWidget {
  final String text;
  final int? maxLines;
  const BulletText(this.text, {super.key, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 9),
            child: Icon(Icons.circle, size: 10, color: AppColors.accent),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              maxLines: maxLines,
              overflow: maxLines == null ? null : TextOverflow.ellipsis,
              style: AppText.body(),
            ),
          ),
        ],
      ),
    );
  }
}

class BulletList extends StatelessWidget {
  final List<String> items;
  final int? maxLines;
  const BulletList(this.items, {super.key, this.maxLines});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [for (final e in items) BulletText(e, maxLines: maxLines)],
  );
}

class SkillCardWidget extends StatelessWidget {
  final String text;
  const SkillCardWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) => Container(
    decoration: getBorderStyle(context),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: Text(text, style: AppText.chip()),
  );
}

class ChipWrap extends StatelessWidget {
  final List<String> items;
  const ChipWrap(this.items, {super.key});

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 6,
    runSpacing: 12,
    children: [for (final e in items) SkillCardWidget(text: e)],
  );
}

/// 46×46 light-filled box with initials.
class InitialsBox extends StatelessWidget {
  final String text;
  const InitialsBox(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: 46,
    height: 46,
    alignment: Alignment.center,
    decoration: getBorderStyle(
      context,
      radius: 8,
      containerColor: AppColors.accent,
    ),
    child: Text(text, style: AppText.base(size: 20, color: AppColors.onAccent)),
  );
}

/// Pill button: height 38, radius 20, light fill.
class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color? color;
  const CustomButton({super.key, required this.label, this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color ?? AppColors.accent,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        mouseCursor: onTap == null
            ? SystemMouseCursors.basic
            : SystemMouseCursors.click,
        child: Container(
          height: 38,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.button(),
          ),
        ),
      ),
    );
  }
}
