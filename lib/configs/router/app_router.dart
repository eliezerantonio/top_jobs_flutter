import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:top_jobs_flutter/features/jobs/domain/entities/advertisement_job_entity.dart';
import 'package:top_jobs_flutter/features/jobs/presentation/navigation/custom_bottom_navigation_bar.dart';
import 'package:top_jobs_flutter/features/jobs/presentation/screens/details_screen/details_screen.dart';
import 'package:top_jobs_flutter/features/jobs/presentation/screens/home_screen/home_screen.dart';
import 'package:top_jobs_flutter/features/auth/presentation/ui/screens/screens.dart';

part 'app_router.g.dart';
const splashScreen = "/splash-screen";
const introScreen = "/intro-screen";
const signinScreen = "/signin-screen";
const signupScreen = "/signup-screen";
const homeScreen = "/home-screen";
const homeNav = "/home-nav";
const detailsScreen = ":job";

@riverpod
GoRouter appRouter(Ref ref) {
  return GoRouter(
  initialLocation: splashScreen,
  routes: [
    GoRoute(path: splashScreen, builder: (context, state) => SplashScreen()),
    GoRoute(path: introScreen, builder: (context, state) => IntroScreen()),
    GoRoute(path: signinScreen, builder: (context, state) => SigninScreen()),
    GoRoute(path: signupScreen, builder: (context, state) => SignupScreen()),
      GoRoute(
        path: homeNav,
        builder: (context, state) => CustomBottomNavigationBar(),
      ),
   


      GoRoute(
        path: homeScreen,
        builder: (context, state) => HomeScreen(),

        routes: [
          GoRoute(
            path: detailsScreen,
            builder:
                (context, state) =>
                    DetailsScreen(state.extra as AdvertisementJobEntity),
          ),
        ],
      ),
  ],
);
}
