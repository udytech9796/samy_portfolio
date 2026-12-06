import 'package:flutter/material.dart';
import '../../../../core/widgets/section_decorations.dart';
import '../../../sidebar/view/widgets/desktop_sidebar.dart';
import 'portfolio_tabs.dart';

class DesktopLayout extends StatefulWidget {
  const DesktopLayout({super.key});
  @override
  State<DesktopLayout> createState() => _DesktopLayoutState();
}

class _DesktopLayoutState extends State<DesktopLayout>
    with SingleTickerProviderStateMixin, PortfolioTabsMixin {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 1280,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesktopSidebar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
              child: Container(
                decoration: getBorderStyle(context),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Shrink-wraps when it fits, scrolls when it doesn't.
                        Flexible(child: buildTabBar(context, isMobile: false)),
                        const SizedBox(width: 20),
                      ],
                    ),
                    const DividerWidget(),
                    Expanded(child: buildTabView(isMobile: false)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
