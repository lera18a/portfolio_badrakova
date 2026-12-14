import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/features/about/about_screen.dart';
import 'package:portfolio_badrakova/features/contact/contact_screen.dart';
import 'package:portfolio_badrakova/features/home/home_screen.dart';
import 'package:portfolio_badrakova/features/main/main_screen.dart';
import 'package:portfolio_badrakova/features/motion_lab/motion_lab_screen.dart';
import 'package:portfolio_badrakova/features/project_detail/project_detail_screen.dart';
import 'package:portfolio_badrakova/features/projects/projects_screen.dart';
import 'package:portfolio_badrakova/features/splash/splash_screen.dart';

@RoutePage()
class AutoRouteAboutRoute extends StatelessWidget {
  const AutoRouteAboutRoute({super.key});

  @override
  Widget build(BuildContext context) => const AboutScreen();
}

@RoutePage()
class AutoRouteContactRoute extends StatelessWidget {
  const AutoRouteContactRoute({super.key});

  @override
  Widget build(BuildContext context) => const ContactScreen();
}

@RoutePage()
class AutoRouteHomeRoute extends StatelessWidget {
  const AutoRouteHomeRoute({super.key});

  @override
  Widget build(BuildContext context) => const HomeScreen();
}

@RoutePage()
class AutoRouteMotionLabRoute extends StatelessWidget {
  const AutoRouteMotionLabRoute({super.key});

  @override
  Widget build(BuildContext context) => const MotionLabScreen();
}

@RoutePage()
class AutoRouteProjectDetailRoute extends StatelessWidget {
  const AutoRouteProjectDetailRoute({super.key});

  @override
  Widget build(BuildContext context) => const ProjectDetailScreen();
}

@RoutePage()
class AutoRouteProjectsRoute extends StatelessWidget {
  const AutoRouteProjectsRoute({super.key});

  @override
  Widget build(BuildContext context) => const ProjectsScreen();
}

@RoutePage()
class AutoRouteMainRoute extends StatelessWidget {
  const AutoRouteMainRoute({super.key});

  @override
  Widget build(BuildContext context) => const MainScreen();
}

@RoutePage()
class AutoRouteSplashRoute extends StatelessWidget {
  const AutoRouteSplashRoute({super.key});

  @override
  Widget build(BuildContext context) => const SplashScreen();
}
