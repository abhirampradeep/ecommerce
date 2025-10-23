import 'package:ecommerce/core/helper/hive.dart';
import 'package:ecommerce/core/helper/themes/app_colors.dart';
import 'package:ecommerce/core/helper/themes/app_theme.dart';
import 'package:ecommerce/core/routing/routing.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

import 'package:get/utils.dart';
import 'package:hive/hive.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    redirectUser();
  }

  Future<void> redirectUser() async {
    var token = await HiveService().retrieveValue('access_token');

    if (token != null && token.isNotEmpty) {
      Get.offNamed(Routes.dashboard);
    } else {
      Get.offNamed(Routes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(color: AppColor.backgroundwhite),
        child: Center(child: Text('E-Commerce', style: AppTextStyles.xLarge)),
      ),
    );
  }
}
