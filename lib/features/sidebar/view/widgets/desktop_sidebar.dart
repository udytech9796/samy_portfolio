import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/di.dart';
import '../../../../core/helpers/methods.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/colors.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../core/widgets/section_decorations.dart';
import '../../../../l10n/app_localizations.dart';
import '../../logic/sidebar_cubit.dart';
import '../../logic/sidebar_states.dart';
import 'profile_image.dart';
import 'row_information_widget.dart';

class DesktopSidebar extends StatelessWidget {
  const DesktopSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BlocProvider(
      create: (_) => getIt<SidebarCubit>()..loadPersonalInfo(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
        child: Container(
          width: 360,
          decoration: getBorderStyle(context),
          child: BlocBuilder<SidebarCubit, SidebarStates>(
            builder: (context, state) {
              final info = state.personalInfoState.data;
              if (state.personalInfoState.isError) {
                return ErrorText(l.loadFailed);
              }
              if (info == null) return const LoadingWidget();
              final cubit = context.read<SidebarCubit>();
              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    ProfileImage(
                      path: info.image,
                      name: info.fullName,
                      size: 200,
                      radius: 20,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      info.fullName,
                      textAlign: TextAlign.center,
                      style: AppText.cardTitle(),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      info.professionalTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppText.base(size: 20, color: AppColors.accent),
                    ),
                    const SizedBox(height: 24),
                    RowInformationWidget(
                      icon: Icons.email_outlined,
                      value: info.email,
                      onTap: () => openInNewTab('mailto:${info.email}'),
                    ),
                    const SizedBox(height: 14),
                    RowInformationWidget(
                      icon: Icons.phone_android,
                      value: info.phone,
                      onTap: () =>
                          openInNewTab('tel:${info.phone.replaceAll(' ', '')}'),
                    ),
                    if (info.location.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      RowInformationWidget(
                        icon: Icons.location_on_outlined,
                        value: info.location,
                      ),
                    ],
                    if (info.linkedIn.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      RowInformationWidget(
                        stringIcon: 'in',
                        value: 'LinkedIn',
                        onTap: () => openInNewTab(info.linkedIn),
                      ),
                    ],
                    if (info.gitHub.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      RowInformationWidget(
                        icon: Icons.code,
                        value: 'GitHub',
                        onTap: () => openInNewTab(info.gitHub),
                      ),
                    ],
                    if (info.cvFile.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      RowInformationWidget(
                        stringIcon: 'cv',
                        value: l.downloadCv,
                        onTap: cubit.downloadCV,
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
