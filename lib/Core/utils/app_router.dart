import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rayz_ecommerce/Features/Home/home_screen.dart';
import 'package:rayz_ecommerce/Features/auth/presentation/views/login_view.dart';
import 'package:rayz_ecommerce/Features/auth/presentation/views/signup_view.dart';
import 'package:rayz_ecommerce/Features/splash/splash_view.dart';




abstract class AppRouter {
  static const String kSplashRoute = '/nhgnhg';
  static const String kLoginRoute = '/gb'; 
  static const String kSignupRoute = '/gfg';
  static const String khomescreen = '/';


  static final router = GoRouter(
    routes: [
      GoRoute(
        path: kSplashRoute,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const SplashView(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
     
      GoRoute(
        path: kLoginRoute,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const LoginView(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ), 
      GoRoute(
        path: kSignupRoute,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const SignupView(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),

       GoRoute(
        path: khomescreen,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const HomeScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),

    ]
  );
  
 
}