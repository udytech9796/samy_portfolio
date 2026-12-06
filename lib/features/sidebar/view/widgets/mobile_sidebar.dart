import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/di.dart';
import '../../../../core/helpers/methods.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/colors.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../logic/sidebar_cubit.dart';
import '../../logic/sidebar_states.dart';
import 'profile_image.dart';
import 'row_information_widget.dart';

class MobileSidebar extends StatelessWidget {
  const MobileSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BlocProvider(
      create: (_) => getIt<SidebarCubit>()..loadPersonalInfo(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.outline(context), width: 1),
          ),
        ),
        child: BlocBuilder<SidebarCubit, SidebarStates>(
          builder: (context, state) {
            final info = state.personalInfoState.data;
            if (state.personalInfoState.isError) {
              return ErrorText(l.loadFailed);
            }
            if (info == null) {
              return const SizedBox(height: 60, child: LoadingWidget());
            }
            final cubit = context.read<SidebarCubit>();
            Widget button(Widget box, String tooltip, VoidCallback onTap) =>
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 10),
                  child: Tooltip(
                    message: tooltip,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(6),
                      onTap: onTap,
                      child: box,
                    ),
                  ),
                );
            return Row(
              children: [
                ProfileImage(
                  path: info.image,
                  name: info.fullName,
                  size: 60,
                  radius: 30,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info.fullName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.meta(),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        info.professionalTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.base(
                          size: 14,
                          color: AppColors.textColor,
                        ),
                      ),
                    ],
                  ),
                ),
                if (info.linkedIn.isNotEmpty)
                  button(
                    const IconBox(stringIcon: 'In', small: true),
                    'LinkedIn',
                    () => openInNewTab(info.linkedIn),
                  ),
                // Fixed: this button used to open LinkedIn (blueprint §8.2).
                if (info.gitHub.isNotEmpty)
                  button(
                    const IconBox(icon: Icons.code, small: true),
                    'GitHub',
                    () => openInNewTab(info.gitHub),
                  ),
                if (info.cvFile.isNotEmpty)
                  button(
                    const IconBox(stringIcon: 'Cv', small: true),
                    l.downloadCv,
                    cubit.downloadCV,
                  ),
                const SizedBox(width: 8),
              ],
            );
          },
        ),
      ),
    );
  }
}
