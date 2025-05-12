import 'package:go_router/go_router.dart';
import 'package:top_jobs_flutter/features/auth/ui/screens/screens.dart';

const splashScreen = "/splash-screen";
const introScreen = "/intro-screen";
const signinScreen = "/signin-screen";
const signupScreen = "/signup-screen";
final router = GoRouter(
  initialLocation: splashScreen,
  routes: [
    GoRoute(path: splashScreen, builder: (context, state) => SplashScreen()),
    GoRoute(path: introScreen, builder: (context, state) => IntroScreen()),
    GoRoute(path: signinScreen, builder: (context, state) => SigninScreen()),
    GoRoute(path: signupScreen, builder: (context, state) => SignupScreen()),
  ],
);
