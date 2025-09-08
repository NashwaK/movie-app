import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:lilac_prjct/ui/booking/bind/booking_bind.dart';
import 'package:lilac_prjct/ui/booking/view/booking_view.dart';
import 'package:lilac_prjct/ui/home/bind/home_bind.dart';
import 'package:lilac_prjct/ui/home/view/home_view.dart';
import 'package:lilac_prjct/ui/home_detail/bind/home_detail_bind.dart';
import 'package:lilac_prjct/ui/home_detail/view/home_detail_view.dart';
import 'package:lilac_prjct/ui/splash/bind/splash_bind.dart';
import 'package:lilac_prjct/ui/splash/view/splash_view.dart';
import 'package:lilac_prjct/utilities/app_route.dart';
abstract class AppPages {
  static final pages = [
    GetPage(
      name: Routes.splash,
      page: () => const SplashView(),
      binding: SplashBind(),
    ),
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
      binding: HomeBind(),
    ),
    GetPage(
      name: Routes.homeDetails,
      page: () => const HomeDetailView(),
      binding: HomeDetailBind(),
    ),
    GetPage(
      name: Routes.bookingPage,
      page: () => const BookingView(),
      binding: BookingBind(),
    ),
  ];
}