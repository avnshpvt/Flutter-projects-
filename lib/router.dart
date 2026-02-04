// import 'dart:developer';
// import 'package:b2b_souq/controllers/auth_controller.dart';
// import 'package:b2b_souq/init.dart';
// import 'package:b2b_souq/views/bottom_nav/main_shell.dart';
// import 'package:b2b_souq/views/login/views/login.dart';
// import 'package:b2b_souq/views/order_deatils/view/order_details.dart';
// import 'package:b2b_souq/views/order_historydetail.dart/view/historydetail.dart';
// import 'package:b2b_souq/views/order_successful/view/order_successful.dart';
// import 'package:b2b_souq/views/product_details/view/product_detail.dart';
// import 'package:b2b_souq/views/register/view/register.dart';
// import 'package:b2b_souq/views/splash/view/splash.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:go_router/go_router.dart';

// const String splashRoute = 'splash';
// const String loginRoute = 'login';
// const String registerRoute = 'register';
// const String navigationRoute = 'navigation';
// const String homeRoute = 'home';
// const String cartRoute = 'cart';
// const String historyRoute = 'history';
// const String favoriteRoute = 'favorite';
// const String profileRoute = 'profile';
// const String productDetailsRoute = 'product_details';
// const String orderdetailsRoute = 'order_details';
// const String ordersuccessfulRoute = 'order_successful';
// const String orderhistoryRoute = 'order_history';

// GoRouter? _router;
// bool redirected = false;

// GoRouter createRouter(AuthController authController) {
//   _router ??= GoRouter(
//     navigatorKey: navigatorKey,
//     initialLocation: '/splash',
//     refreshListenable: authController,
//     errorBuilder: (context, state) {
//       log('Error Builder: ${state.uri.path}');
//       if (state.uri.path.contains('/__/auth') && !redirected) {
//         redirected = true;
//         return const LoginScreen();
//       }
//       return const SizedBox();
//     },
//     routes: [
//       GoRoute(
//         path: '/splash',
//         name: splashRoute,
//         pageBuilder: (context, state) =>
//             const CupertinoPage(child: SplashScreen()),
//         routes: [
//           GoRoute(
//             path: 'login',
//             name: loginRoute,
//             pageBuilder: (context, state) =>
//                 CupertinoPage(child: LoginScreen()),
//             // pageBuilder: (context, state) =>
//             //     bottomToTopTransition(context, state, const ()),
//             routes: [
//               GoRoute(
//                 path: 'register',
//                 name: registerRoute,
//                 pageBuilder: (context, state) => rightToLeftTransition(
//                   context,
//                   state,
//                   const RegisterScreen(),
//                 ),
//               ),
//               GoRoute(
//                 path: 'navigation',
//                 name: navigationRoute,
//                 pageBuilder: (context, state) =>
//                     rightToLeftTransition(context, state, MainShell()),
//                 routes: [
//                   GoRoute(
//                     path: 'product_details',
//                     name: productDetailsRoute,
//                     pageBuilder: (context, state) => rightToLeftTransition(
//                       context,
//                       state,
//                       ProductDetailsScreen(),
//                     ),
//                   ),
//                   GoRoute(
//                     path: 'order_details',
//                     name: orderdetailsRoute,
//                     pageBuilder: (context, state) => rightToLeftTransition(
//                       context,
//                       state,
//                       const OrderDetailsScreen(),
//                     ),
//                   ),
//                   GoRoute(
//                     path: 'order_successful',
//                     name: ordersuccessfulRoute,
//                     pageBuilder: (context, state) => rightToLeftTransition(
//                       context,
//                       state,
//                       const OrderSuccessScreen(),
//                     ),
//                   ),
//                   GoRoute(
//                     path: 'order_history',
//                     name: orderhistoryRoute,
//                     pageBuilder: (context, state) => rightToLeftTransition(
//                       context,
//                       state,
//                       const OrderhistoryPage(),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     ],
//   );

//   return _router!;
// }

// /// Splash screen with automatic transition to login
// class SplashScreenWithTransition extends StatefulWidget {
//   const SplashScreenWithTransition({super.key});

//   @override
//   State<SplashScreenWithTransition> createState() =>
//       _SplashScreenWithTransitionState();
// }

// class _SplashScreenWithTransitionState
//     extends State<SplashScreenWithTransition> {
//   @override
//   void initState() {
//     super.initState();

//     // Wait 3 seconds then navigate to login
//     Future.delayed(const Duration(seconds: 3), () {
//       if (mounted) {
//         // Navigate to login WITHOUT skipAnimation flag
//         // This lets the login route apply its own transition
//         context.go('/splash/login');
//       }
//     });
//   }

//   @override
//   void dispose() {
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const SplashScreen();
//   }
// }

// /// Bottom → Top transition
// Page<dynamic> bottomToTopTransition(
//   BuildContext context,
//   GoRouterState state,
//   Widget child,
// ) {
//   return CustomTransitionPage(
//     key: state.pageKey,
//     child: child,
//     transitionDuration: const Duration(milliseconds: 500),
//     reverseTransitionDuration: const Duration(milliseconds: 300),
//     transitionsBuilder: (context, animation, secondaryAnimation, child) {
//       const begin = Offset(0.0, 1.0);
//       const end = Offset.zero;
//       const curve = Curves.easeOutCubic;

//       final tween = Tween(
//         begin: begin,
//         end: end,
//       ).chain(CurveTween(curve: curve));

//       return SlideTransition(position: animation.drive(tween), child: child);
//     },
//   );
// }

// /// Right → Left transition
// Page<dynamic> rightToLeftTransition(
//   BuildContext context,
//   GoRouterState state,
//   Widget child,
// ) {
//   return CustomTransitionPage(
//     key: state.pageKey,
//     child: child,
//     transitionDuration: const Duration(milliseconds: 300),
//     transitionsBuilder: (context, animation, secondaryAnimation, child) {
//       const begin = Offset(1.0, 0.0);
//       const end = Offset.zero;
//       const curve = Curves.easeOutCubic;

//       final tween = Tween(
//         begin: begin,
//         end: end,
//       ).chain(CurveTween(curve: curve));

//       return SlideTransition(position: animation.drive(tween), child: child);
//     },
//   );
// }

// /// Left → Right transition
// Page<dynamic> leftToRightTransition(
//   BuildContext context,
//   GoRouterState state,
//   Widget child,
// ) {
//   return CustomTransitionPage(
//     key: state.pageKey,
//     child: child,
//     transitionDuration: const Duration(milliseconds: 300),
//     transitionsBuilder: (context, animation, secondaryAnimation, child) {
//       const begin = Offset(-1.0, 0.0);
//       const end = Offset.zero;
//       const curve = Curves.easeOutCubic;

//       final tween = Tween(
//         begin: begin,
//         end: end,
//       ).chain(CurveTween(curve: curve));

//       return SlideTransition(position: animation.drive(tween), child: child);
//     },
//   );
// }

import 'dart:developer';
import 'package:b2b_souq/controllers/auth_controller.dart';
import 'package:b2b_souq/init.dart';
import 'package:b2b_souq/views/bottom_nav/main_shell.dart';
import 'package:b2b_souq/views/login/views/login.dart';
import 'package:b2b_souq/views/order_deatils/view/order_details.dart';
import 'package:b2b_souq/views/order_historydetail.dart/view/historydetail.dart';
import 'package:b2b_souq/views/order_successful/view/order_successful.dart';
import 'package:b2b_souq/views/product_details/view/product_detail.dart';
import 'package:b2b_souq/views/register/view/register.dart';
import 'package:b2b_souq/views/splash/view/splash.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

const String splashRoute = 'splash';
const String loginRoute = 'login';
const String registerRoute = 'register';
const String navigationRoute = 'navigation';
const String homeRoute = 'home';
const String cartRoute = 'cart';

const String historyRoute = 'history';
const String favoriteRoute = 'favorite';
const String profileRoute = 'profile';
const String productDetailsRoute = 'product_details';
const String orderdetailsRoute = 'order_details';
const String ordersuccessfulRoute = 'order_successful';
const String orderhistoryRoute = 'order_history';
GoRouter? _router;
bool redirected = false;
GoRouter createRouter(AuthController authController) {
  _router ??= GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: '/splash',
    refreshListenable: authController,
    errorBuilder: (context, state) {
      log('Error Builder: ${state.uri.path}');
      if (state.uri.path.contains('/__/auth') && !redirected) {
        redirected = true;
        return const LoginScreen();
      }
      return const SizedBox();
    },
    routes: [
      /// SPLASH
      GoRoute(
        path: '/splash',
        name: splashRoute,
        pageBuilder: (context, state) =>
            const CupertinoPage(child: SplashScreen()),
        routes: [
          /// LOGIN (BOTTOM → TOP)
          GoRoute(
            path: 'login',
            name: loginRoute,
            pageBuilder: (context, state) =>
                bottomToTopTransition(context, state, const LoginScreen()),
            routes: [
              /// REGISTER (RIGHT → LEFT)
              GoRoute(
                path: 'register',
                name: registerRoute,
                pageBuilder: (context, state) => rightToLeftTransition(
                  context,
                  state,
                  const RegisterScreen(),
                ),
              ),

              /// MAIN NAVIGATION
              GoRoute(
                path: 'navigation',
                name: navigationRoute,
                pageBuilder: (context, state) =>
                    rightToLeftTransition(context, state, MainShell()),
                routes: [
                  GoRoute(
                    path: 'product_details',
                    name: productDetailsRoute,
                    pageBuilder: (context, state) =>
                        CupertinoPage(child: ProductDetailsScreen()),
                  ),
                  GoRoute(
                    path: 'order_details',
                    name: orderdetailsRoute,
                    pageBuilder: (context, state) => rightToLeftTransition(
                      context,
                      state,
                      const OrderDetailsScreen(),
                    ),
                  ),
                  GoRoute(
                    path: 'order_successful',
                    name: ordersuccessfulRoute,
                    pageBuilder: (context, state) => rightToLeftTransition(
                      context,
                      state,
                      const OrderSuccessScreen(),
                    ),
                  ),
                  GoRoute(
                    path: 'order_history',
                    name: orderhistoryRoute,
                    pageBuilder: (context, state) => rightToLeftTransition(
                      context,
                      state,
                      const OrderhistoryPage(),
                    ),
                  ),
                ],
              ),

              /// BOTTOM NAV TABS
              GoRoute(
                path: 'home',
                name: homeRoute,
                pageBuilder: (context, state) =>
                    CupertinoPage(child: MainShell(initialIndex: 0)),
              ),
              GoRoute(
                path: 'cart',
                name: cartRoute,
                pageBuilder: (context, state) =>
                    CupertinoPage(child: MainShell(initialIndex: 1)),
              ),
              GoRoute(
                path: 'history',
                name: historyRoute,
                pageBuilder: (context, state) =>
                    CupertinoPage(child: MainShell(initialIndex: 2)),
              ),
              GoRoute(
                path: 'favorite',
                name: favoriteRoute,
                pageBuilder: (context, state) =>
                    CupertinoPage(child: MainShell(initialIndex: 3)),
              ),
              GoRoute(
                path: 'profile',
                name: profileRoute,
                pageBuilder: (context, state) =>
                    CupertinoPage(child: MainShell(initialIndex: 4)),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  return _router!;
}

/// Splash screen with automatic transition to login
class SplashScreenWithTransition extends StatefulWidget {
  const SplashScreenWithTransition({super.key});
  @override
  State<SplashScreenWithTransition> createState() =>
      _SplashScreenWithTransitionState();
}

class _SplashScreenWithTransitionState
    extends State<SplashScreenWithTransition> {
  @override
  void initState() {
    super.initState();
    // Wait 3 seconds then navigate to login
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        // Navigate to login WITHOUT skipAnimation flag
        //// This lets the login route apply its own transition
        context.go('/splash/login');
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const SplashScreen();
  }
}

/// Bottom → Top transition
Page<dynamic> bottomToTopTransition(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 500),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(0.0, 1.0);
      const end = Offset.zero;
      const curve = Curves.easeOutCubic;
      final tween = Tween(
        begin: begin,
        end: end,
      ).chain(CurveTween(curve: curve));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

/// Right → Left transition
Page<dynamic> rightToLeftTransition(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.easeOutCubic;
      final tween = Tween(
        begin: begin,
        end: end,
      ).chain(CurveTween(curve: curve));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

/// Left → Right transition
Page<dynamic> leftToRightTransition(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(-1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.easeOutCubic;
      final tween = Tween(
        begin: begin,
        end: end,
      ).chain(CurveTween(curve: curve));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}
