import 'package:ecommerce/controller/logincontroller.dart';
import 'package:ecommerce/core/helper/themes/app_colors.dart';
import 'package:ecommerce/core/helper/themes/app_theme.dart';
import 'package:ecommerce/widgets/customtextformfield.dart';
import 'package:ecommerce/widgets/textformfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final controller = Get.find<Logincontroller>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundwhite,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Login Screen',
                style: AppTextStyles.xRegular.copyWith(
                  color: AppColor.black,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -.2,
                ),
              ),
              SizedBox(height: 20),
              HeaderCustomtextformfieldWidget(
                controller: controller.emailcontroller,
                headertext: 'Email',
              ),
              SizedBox(height: 25),
              HeaderCustomtextformfieldWidget(
                controller: controller.passwordcontroller,
                headertext: 'Password',
              ),
              SizedBox(height: 40),
              Obx(
                () => buttonWidget(
                  buttonContent: 'Login',
                  isLoading: controller.isLoading.value,
                  ontap: () {
                    if (!controller.isLoading.value) {
                      controller.userLogin(
                        controller.emailcontroller.text,
                        controller.passwordcontroller.text,
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class buttonWidget extends StatelessWidget {
  const buttonWidget({
    super.key,
    this.buttonContent = '',
    this.ontap,
    this.isLoading = false,
  });

  final String? buttonContent;
  final Function()? ontap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: Get.width,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: isLoading
              ? Center(
                  child: SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColor.white),
                    ),
                  ),
                )
              : Text(
                  buttonContent ?? '',
                  style: AppTextStyles.xRegular.copyWith(
                    color: AppColor.white,
                    letterSpacing: -.2,
                  ),
                  textAlign: TextAlign.center,
                ),
        ),
      ),
    );
  }
}
