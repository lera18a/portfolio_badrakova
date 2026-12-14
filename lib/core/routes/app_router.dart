import 'package:auto_route/auto_route.dart';
import 'package:portfolio_badrakova/core/routes/app_router.gr.dart';
import 'package:portfolio_badrakova/core/routes/routes.dart';

// part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'AutoRoute,')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: MainRoute.page,
      path: Routes.main,
      initial: true,
      children: [
        AutoRoute(page: HomeRoute.page, path: Routes.home, initial: true),
        AutoRoute(page: ProjectsRoute.page, path: Routes.projects),
        AutoRoute(page: AboutRoute.page, path: Routes.about),
        AutoRoute(page: ContactRoute.page, path: Routes.contact),
      ],
    ),
    AutoRoute(page: ProjectDetailRoute.page, path: Routes.projectDetail),
    AutoRoute(page: MotionLabRoute.page, path: Routes.motionLab),
    AutoRoute(page: SplashRoute.page, path: Routes.splash),
    RedirectRoute(path: '*', redirectTo: '/home'),
  ];
}
