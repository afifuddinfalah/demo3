import 'package:get/get.dart';
import '../modules/laundry/laundry_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LAUNDRY;

  static final routes = [
    GetPage(name: _Paths.LAUNDRY, page: () => LaundryView()),
  ];
}
