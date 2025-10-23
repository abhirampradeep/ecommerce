import 'package:ecommerce/core/helper/themes/app_colors.dart';
import 'package:ecommerce/core/helper/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class HeaderCustomtextformfieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final Widget? suffixIcon;
  final String hintText;
  final TextInputType textInputType;
  final String headertext;
  final bool needobscuretext;
  final FocusNode? focusNode;
  final Function(String)? onFieldSubmitted;
  final TextInputAction? textInputAction;
  final Function(String)? onChangedvalue;
  final String? errorText;

  const HeaderCustomtextformfieldWidget({
    super.key,
    required this.controller,
    this.suffixIcon,
    this.headertext = '',
    this.needobscuretext = false,
    this.textInputType = TextInputType.text,
    this.hintText = '',
    this.focusNode,
    this.onFieldSubmitted,
    this.textInputAction,
    this.onChangedvalue,
    this.errorText = '',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          headertext,
          style: AppTextStyles.xsBody.copyWith(
            color: AppColor.black,
            fontWeight: FontWeight.w400,

            letterSpacing: -.2,
          ),
        ),
        const SizedBox(height: 3),
        Container(
          width: Get.width,
          child: TextFormField(
            style: TextStyle(color: AppColor.black),
            onChanged: onChangedvalue,
            onFieldSubmitted: onFieldSubmitted,
            focusNode: focusNode,
            obscureText: needobscuretext,
            controller: controller,
            keyboardType: textInputType,
            textInputAction: textInputAction ?? TextInputAction.next,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColor.backgroundwhite,
              hintText: hintText,
              hintStyle: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 22,
                color: AppColor.black.withOpacity(0.5),
                letterSpacing: -.1,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 15),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.0),
                borderSide: BorderSide(color: AppColor.black),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.0),
                borderSide: BorderSide(color: AppColor.black),
              ),
              suffixIcon: suffixIcon,
            ),
          ),
        ),

        if (errorText != null && errorText!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            errorText ?? 'aaa',
            // style: GoogleFonts.plusJakartaSans(
            //   fontSize: 12,
            //   color: AppColor.grey,
            // ),
          ),
        ],
      ],
    );
  }
}
