import 'package:ecommerce/core/api/api_response.dart';
import 'package:ecommerce/core/helper/enums.dart';
import 'package:ecommerce/core/helper/hive.dart';
import 'package:ecommerce/core/helper/themes/app_color_theme.dart';
import 'package:ecommerce/core/helper/themes/app_colors.dart';
import 'package:ecommerce/core/routing/routing.dart';
import 'package:ecommerce/repo/auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class Logincontroller extends GetxController {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();

  final isLoading = false.obs;

  final AuthRepository _authRepository = AuthRepository();
  final loginResponse = ApiResponse.initial().obs;

  @override
  void onClose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.onClose();
  }

  void reset() {
    passwordcontroller.clear();
    emailcontroller.clear();
  }

  Future<void> userLogin(String email, String password) async {
    isLoading.value = true;

    print('the value is');
    print(email);
    loginResponse.value = ApiResponse.loading();

    final result = await _authRepository.login(email, password);

    if (result.state == ResponseState.completed && result.data != null) {
      print('the login response is');
      print(result.statusCode);
      try {
        if (result.statusCode == '201') {
          isLoading.value = false;
          print('the access token is');
          print(result.data['access_token']);
          await HiveService().storeValue(
            'access_token',
            result.data['access_token'],
          );
          print('entered here');
          // await saveStringData('dev_otp', value: otp);
          reset();
          Get.toNamed(Routes.dashboard);
        }
      } catch (e) {
        isLoading.value = false;
        print(e);
        Get.snackbar(
          'Error',
          'Failed to send OTP',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColor.red,
          colorText: AppColor.white,
        );
      }
    } else if (result.state == ResponseState.error) {
      Get.snackbar(
        'Error',
        result.failure?.message ?? 'something went wrong',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColor.red,
        colorText: AppColor.white,
      );
      isLoading.value = false;
    }
  }
}
