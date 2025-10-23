import 'package:ecommerce/core/helper/assets.gen.dart';
import 'package:ecommerce/core/helper/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_svg/flutter_svg.dart';

class CustomTextFormField extends StatelessWidget {
  final String hintText;
  final SvgGenImage? prefixSvgPath; // <--- Changed to SVG path
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final FormFieldValidator<String>? validator;
  final bool obscureText;
  final ValueChanged<String>? onChanged;
  final String? errorText;
  final bool needrightText;
  final Function()? ontap;
  final bool readonly;

  const CustomTextFormField({
    Key? key,
    required this.hintText,
    this.prefixSvgPath,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.obscureText = false,
    this.onChanged,
    this.errorText,
    this.ontap,
    this.readonly = false,
    this.needrightText = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          readOnly: readonly,
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          onChanged: onChanged,
          onTap: ontap,
          inputFormatters: keyboardType == TextInputType.phone
              ? <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ]
              : null,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 3,
              horizontal: 0,
            ),
            prefixIcon: prefixSvgPath != null
                ? Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: prefixSvgPath!.svg(
                      width: 20,
                      height: 20,
                      colorFilter: ColorFilter.mode(
                        Colors.black,
                        BlendMode.srcIn,
                      ),
                    ),
                  )
                : null,
            prefixIconConstraints: BoxConstraints(minWidth: 30, minHeight: 5),
            hintText: hintText,
            hintStyle: const TextStyle(
              color: AppColor.black,
              fontWeight: FontWeight.w400,
              fontSize: 16,
            ),
            border: UnderlineInputBorder(),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1.2),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
            ),
          ),
          style: const TextStyle(
            color: AppColor.black,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        if (errorText != null && errorText!.isNotEmpty) ...[
          SizedBox(height: 6),
          Text(errorText!, style: TextStyle(color: Colors.red, fontSize: 12)),
        ],
      ],
    );
  }
}
