import 'package:ecommerce/view/cartpage/cartpage.dart';
import 'package:ecommerce/view/dashboard/dashboard.dart';
import 'package:ecommerce/view/login/login.dart';
import 'package:ecommerce/view/splash/splash.dart';
import 'package:get/route_manager.dart';

class Routes {
  static const String home = '/';
  static const String splash = '/splash';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String cartpage = '/cartpage';
}

final getPages = [
  GetPage(
    name: Routes.splash,
    page: () => SplashScreen(),
    transition: Transition.fadeIn,
    transitionDuration: Duration(milliseconds: 1000),
  ),
  GetPage(
    name: Routes.login,
    page: () => LoginScreen(),
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: 500),
  ),
  GetPage(
    name: Routes.dashboard,
    page: () => DashboardScreen(),
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: 500),
  ),

  GetPage(
    name: Routes.cartpage,
    page: () => Cartpage(),
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: 500),
  ),
];
