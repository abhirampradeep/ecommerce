import 'package:ecommerce/controller/dashboardcontroller.dart';
import 'package:ecommerce/controller/logincontroller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';

Future<void> getDiInit() async {
  Get.put(Logincontroller());
  Get.put(DashboardController());
}
