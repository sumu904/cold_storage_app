import 'package:crop_track/features/screens/home/empty_token/screen/empty_token_screen.dart';
import 'package:crop_track/routes/routes_name.dart';
import 'package:get/get.dart';
import '../features/auth/login/login_screen.dart';
import '../features/screens/home/counted_token/screen/counted_token_screen.dart';
import '../features/screens/home/empty_token/token_entry/screen/token_entry_screen.dart';
import '../features/screens/home/home_screen.dart';
import '../features/screens/splash/splash_screen.dart';



class AppRoutes {
  static appRoutes() => [

    GetPage(
      name: RoutesName.splashScreen,
      page: () => const SplashScreen(),
    ),

    GetPage(
      name: RoutesName.loginScreen,
      page: () =>  LoginScreen(),
    ),

    GetPage(
      name: RoutesName.homeScreen,
      page: () =>  HomeScreen(),
    ),

    GetPage(
      name: RoutesName.emptyTokenScreen,
      page: () => EmptyTokenScreen(),
     /* binding: BindingsBuilder(() {
        Get.lazyPut(() => EmptyDolilController());
      }),*/
    ),

    GetPage(
      name: RoutesName.tokenEntryScreen,
      page: () => TokenEntryScreen(),
    ),

    GetPage(
      name: RoutesName.countedTokenScreen,
      page: () => CountedTokenScreen(),
    ),

   /* GetPage(
      name: RoutesName.initialScreen,
      page: () => const InitialScreen(),
    ),

    GetPage(
      name: RoutesName.loginScreen,
      page: () =>  LoginScreen(),
    ),

    GetPage(
     name: RoutesName.homeScreen,
     page: () =>  HomeScreen(),
    ),

    GetPage(
      name: RoutesName.dashboardScreen,
      page: () =>  DashboardScreen(),
    ),

    GetPage(
      name: RoutesName.billingUnitReport,
      page: () =>  BillingUnitReport(),
    ),

    GetPage(
      name: RoutesName.tripTypeReport,
      page: () =>  TripTypeReport(),
    ),

    GetPage(
      name: RoutesName.fuelConsumptionReport,
      page: () =>  FuelConsumptionReport(),
    ),

    GetPage(
      name: RoutesName.createTripScreen,
      page: () =>  CreateTripScreen(),
    ),

    GetPage(
      name: RoutesName.quotationScreen,
      page: () =>  QuotationScreen(),
    ),

    GetPage(
      name: RoutesName.tripHistoryScreen,
      page: () =>  TripHistoryScreen(),
    ),

    GetPage(
      name: RoutesName.proofOfDeliveryScreenTms,
      page: () =>  ProofOfDeliveryScreenTms(),
    ),

    GetPage(
      name: RoutesName.proofOfDeliveryScreen3ms,
      page: () =>  ProofOfDeliveryScreen3ms(),
    ),

    GetPage(
      name: RoutesName.fuelEntryList,
      page: () =>  FuelEntryList(),
    ),

    GetPage(
      name: RoutesName.updateTmsTrip,
      page: () =>  UpdateTmsTrip(),
    ),

    GetPage(
      name: RoutesName.update3msTrip,
      page: () =>  Update3msTrip(),
    ),

    GetPage(
      name: RoutesName.challanScreen,
      page: () => ChallanScreen(tripNo: Get.arguments as String), //  Pass via Get.arguments
    ),*/
  ];
}