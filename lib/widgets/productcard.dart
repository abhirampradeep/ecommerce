import 'package:ecommerce/core/helper/themes/app_colors.dart';
import 'package:ecommerce/core/helper/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ProductCard extends StatelessWidget {
  final String? imag;
  final Function()? ontap;
  final String? title;
  final String? slug;
  final double? price;
  final int count;
  final Function()? onIncrement;
  final Function()? onDecrement;

  const ProductCard({
    super.key,
    this.imag,
    this.price,
    this.slug,
    this.title,
    this.ontap,
    required this.count,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              child: Stack(
                children: [
                  Container(
                    width: Get.width,
                    color: AppColor.white,

                    child: imag!.isNotEmpty
                        ? Image.network(
                            imag ?? '',
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 40,
                                  color: Colors.grey,
                                ),
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Shimmer(
                                duration: const Duration(seconds: 3),
                                interval: const Duration(seconds: 5),
                                color: AppColor.grey,
                                colorOpacity: 0.3,
                                enabled: true,

                                direction: const ShimmerDirection.fromLTRB(),
                                child: Container(color: AppColor.lightgrey),
                              );
                            },
                          )
                        : Icon(Icons.image, size: 40, color: Colors.grey),
                  ),
                  // Favorite Icon
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.favorite_border,
                        size: 18,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            flex: 2,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColor.greyLight,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      slug ?? '',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColor.black,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: 6),

                  // Product Title
                  Text(
                    title ?? '',
                    style: AppTextStyles.xsBody.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColor.black,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Spacer(),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${price}',
                        style: AppTextStyles.xRegular.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColor.black,
                        ),
                      ),
                      // GestureDetector(
                      //   onTap: ontap,
                      //   child: Container(
                      //     padding: EdgeInsets.all(6),
                      //     decoration: BoxDecoration(
                      //       color: AppColor.black,
                      //       shape: BoxShape.circle,
                      //     ),
                      //     child: Icon(
                      //       Icons.add_shopping_cart,
                      //       size: 16,
                      //       color: Colors.white,
                      //     ),
                      //   ),
                      // ),
                      if (count == 0)
                        GestureDetector(
                          onTap: onIncrement,
                          child: Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: AppColor.black,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.add_shopping_cart,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        )
                      else
                        Row(
                          children: [
                            GestureDetector(
                              onTap: onDecrement,
                              child: Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: AppColor.black,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.remove,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                              ),
                              child: Text(
                                count.toString(),
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.black,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: onIncrement,
                              child: Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: AppColor.black,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.add,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
