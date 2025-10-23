import 'package:ecommerce/core/helper/themes/app_colors.dart';
import 'package:ecommerce/core/helper/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Customappbar extends StatefulWidget {
  const Customappbar({super.key, required this.title, this.onTap, this.count,this.onCartTap});

  final String title;
  final Function()? onTap;
  final String? count;
  final Function()? onCartTap;

  @override
  State<Customappbar> createState() => _CustomappbarState();
}

class _CustomappbarState extends State<Customappbar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColor.backgroundwhite),
      child: AppBar(
        backgroundColor: AppColor.backgroundwhite,
        centerTitle: false,
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            GestureDetector(
              onTap: widget.onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Icon(Icons.menu, size: 24, color: AppColor.black),
              ),
            ),
            SizedBox(width: 10),
            Text(
              widget.title,
              style: AppTextStyles.xRegular.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColor.black,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: widget.count == 0
                ? Icon(Icons.shopping_cart, size: 20, color: AppColor.black)
                : GestureDetector(
                  onTap:widget.onCartTap ,
                  child: Badge(
                      backgroundColor: AppColor.red,
                      label: Text(
                        widget.count ?? '0',
                        style: AppTextStyles.xxxsBody.copyWith(
                          color: AppColor.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      child: Icon(
                        Icons.shopping_cart,
                        size: 20,
                        color: AppColor.black,
                      ),
                    ),
                ),
          ),
        ],
        elevation: 0,
      ),
    );
  }
}
