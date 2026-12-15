import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/config/app_config.dart';
import 'package:portfolio_badrakova/core/routes/app_router.gr.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/features/main/appBar/hud_app_bar.dart';
import 'package:portfolio_badrakova/features/main/hud_nav_bar.dart';

class MainScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        HomeRoute(),
        ProjectsRoute(),
        AboutRoute(),
        ContactRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        final breakpoint = AppConfig().desktopBreakpoint;

        return LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= breakpoint;

            return Scaffold(
              backgroundColor: HudPalette.dark.background,
              body: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    if (isDesktop)
                      HudAppBar(
                        currentIndex: tabsRouter.activeIndex,
                        onTabSelected: tabsRouter.setActiveIndex,
                      ),
                    Expanded(child: child),
                  ],
                ),
              ),
              bottomNavigationBar: isDesktop
                  ? null
                  : HudNavBar(
                      currentIndex: tabsRouter.activeIndex,
                      onTap: tabsRouter.setActiveIndex,
                    ),
            );
          },
        );
      },
    );
  }
}
