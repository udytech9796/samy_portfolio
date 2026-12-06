import 'package:flutter/material.dart';
import '../../../../core/di/di.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../about/view/about_page.dart';
import '../../../experience/view/experience_page.dart';
import '../../../projects/view/projects_page.dart';
import '../../logic/home_cubit.dart';
import 'keep_alive_page.dart';

/// Owns the TabController, synced with [HomeCubit] so the selected tab
/// survives desktop ⇄ mobile switches. Shared by both layouts.
mixin PortfolioTabsMixin<T extends StatefulWidget>
    on State<T>, SingleTickerProviderStateMixin<T> {
  final HomeCubit homeCubit = getIt();
  late final TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: homeCubit.state.currentTabIndex,
    )..addListener(() => homeCubit.changeTabBarIndex(tabController.index));
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  Widget buildTabBar(BuildContext context, {required bool isMobile}) {
    final l = AppLocalizations.of(context);
    final labels = [l.tabAbout, l.tabExperience, l.tabProjects];
    return TabBar(
      controller: tabController,
      isScrollable: !isMobile,
      tabAlignment: isMobile ? TabAlignment.fill : TabAlignment.start,
      labelPadding: EdgeInsets.symmetric(horizontal: isMobile ? 4 : 16),
      dividerColor: Colors.transparent,
      indicatorColor: AppColors.accent,
      indicatorWeight: 2.5,
      indicatorSize: TabBarIndicatorSize.tab,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      labelColor: AppColors.textColor,
      unselectedLabelColor: AppColors.textSecondary,
      labelStyle: AppText.tab().copyWith(color: null),
      unselectedLabelStyle: AppText.tab().copyWith(color: null),
      tabs: [
        for (final label in labels)
          Tab(
            height: 48,
            child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
      ],
    );
  }

  Widget buildTabView({required bool isMobile}) => TabBarView(
    controller: tabController,
    children: [
      const KeepAlivePage(child: AboutPage()),
      KeepAlivePage(child: ExperiencePage(isMobile: isMobile)),
      const KeepAlivePage(child: ProjectPage()),
    ],
  );
}
