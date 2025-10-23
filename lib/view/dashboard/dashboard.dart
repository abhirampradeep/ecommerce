import 'package:ecommerce/controller/dashboardcontroller.dart';
import 'package:ecommerce/core/helper/enums.dart';
import 'package:ecommerce/core/helper/themes/app_colors.dart';
import 'package:ecommerce/core/helper/themes/app_theme.dart';
import 'package:ecommerce/core/routing/routing.dart';
import 'package:ecommerce/model/productlist.dart';
import 'package:ecommerce/widgets/customappbar.dart';
import 'package:ecommerce/widgets/productcard.dart';
import 'package:ecommerce/widgets/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final controller = Get.find<DashboardController>();

  @override
  void initState() {
    super.initState();
    controller.getProductList();
    controller.getCategoryList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColor.backgroundwhite,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Obx(() {
          return Customappbar(
            title: 'Dashboard',
            count: controller.productCartCounts.values
                .fold<int>(0, (sum, count) => sum + count)
                .toString(),
            onTap: () {
              _scaffoldKey.currentState?.openDrawer();
            },
            onCartTap: () {
              Get.toNamed(Routes.cartpage);
            },
          );
        }),
      ),
      drawer: Drawer(
        backgroundColor: AppColor.backgroundwhite,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: AppColor.black),
              child: Text(
                'Categories',
                style: AppTextStyles.xLarge.copyWith(
                  color: AppColor.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              title: Text(
                'All Products',
                style: AppTextStyles.xRegular.copyWith(
                  fontSize: 15,
                  color: AppColor.black,
                  fontWeight: FontWeight.w700,
                ),
              ),
              onTap: () {
                controller.selectedIndex.value = null;
                Get.back();
              },
            ),
            Obx(() {
              if (controller.isLoading.value) {
                return Column(
                  children: List.generate(
                    10,
                    (index) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Shimmereffect(),
                    ),
                  ),
                );
              }

              return Column(
                children: controller.cateogryList.map((category) {
                  return ListTile(
                    title: Text(
                      category.name,
                      style: AppTextStyles.xRegular.copyWith(
                        fontSize: 14,
                        color: AppColor.black,
                      ),
                    ),
                    onTap: () {
                      controller.selectedIndex.value = category.id;
                      Get.back();
                    },
                  );
                }).toList(),
              );
            }),
          ],
        ),
      ),
      body: Obx(() {
        if (controller.productlistResponse.value.state ==
            ResponseState.loading) {
          return Center(child: CircularProgressIndicator(color: Colors.black));
        }

        if (controller.productlistResponse.value.state == ResponseState.error) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 60, color: Colors.red),
                SizedBox(height: 16),
                Text(
                  controller.productlistResponse.value.failure?.message ??
                      'Something went wrong',
                  style: AppTextStyles.xRegular.copyWith(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => controller.getProductList(),
                  child: Text('Retry'),
                ),
              ],
            ),
          );
        }

        final products = controller.productList;

        if (products.isEmpty) {
          return Center(
            child: Text(
              'No products available',
              style: AppTextStyles.xRegular.copyWith(color: Colors.grey),
            ),
          );
        }

        return ResponsiveProductList(
          products: products,
          controller: controller,
        );
      }),
    );
  }
}

class ResponsiveProductList extends StatelessWidget {
  final List<ProductList> products;
  final DashboardController controller;

  const ResponsiveProductList({
    super.key,
    required this.products,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        if (width < 600) {
          return _buildGridView(crossAxisCount: 2);
        } else if (width < 900) {
          return _buildGridView(crossAxisCount: 3);
        } else {
          if (height < width * 0.6) {
            return _buildListView();
          }
          return _buildGridView(crossAxisCount: 4);
        }
      },
    );
  }

  Widget _buildGridView({required int crossAxisCount}) {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 0.7,
        crossAxisSpacing: 15,
        mainAxisSpacing: 18,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return Obx(() {
          final count = controller.getProductCount(product.id.toString() ?? '');
          return ProductCard(
            imag: product.category.image,
            title: product.title,
            price: product.price,
            slug: product.category.slug,
            count: count,
            onIncrement: () =>
                controller.incrementProductCount(product.id.toString() ?? ''),
            onDecrement: () =>
                controller.decrementProductCount(product.id.toString() ?? ''),
            ontap: () {}, // optional, separate from increment/decrement
          );
        });
      },
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return Obx(() {
          final count = controller.getProductCount(product.id.toString());
          return ProductCard(
            imag: product.category.image,
            title: product.title,
            price: product.price,
            slug: product.category.slug,
            count: count,
            onIncrement: () =>
                controller.incrementProductCount(product.id.toString()),
            onDecrement: () =>
                controller.decrementProductCount(product.id.toString()),
            ontap: () {}, // optional, separate from increment/decrement
          );
        });
      },
    );
  }
}
