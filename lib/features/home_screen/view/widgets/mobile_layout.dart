import 'package:flutter/material.dart';
import '../../../../core/widgets/section_decorations.dart';
import '../../../sidebar/view/widgets/mobile_sidebar.dart';
import 'portfolio_tabs.dart';

class MobileLayout extends StatefulWidget {
  const MobileLayout({super.key});
  @override
  State<MobileLayout> createState() => _MobileLayoutState();
}

class _MobileLayoutState extends State<MobileLayout>
    with SingleTickerProviderStateMixin, PortfolioTabsMixin {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const MobileSidebar(),
          buildTabBar(context, isMobile: true),
          const DividerWidget(),
          Expanded(child: buildTabView(isMobile: true)),
        ],
      ),
    );
  }
}
