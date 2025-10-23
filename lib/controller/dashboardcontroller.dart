import 'package:ecommerce/core/api/api_exception.dart';
import 'package:ecommerce/core/api/api_response.dart';
import 'package:ecommerce/core/helper/enums.dart';
import 'package:ecommerce/model/cateogrylist.dart';
import 'package:ecommerce/model/productlist.dart';
import 'package:ecommerce/repo/dashboard.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class DashboardController extends GetxController {
  final productlistResponse = ApiResponse.initial().obs;
  final categorylistResponse = ApiResponse.initial().obs;
  final isLoading = false.obs;

  final DashboardRepository dashboardRepository = DashboardRepository();
  final productList = <ProductList>[].obs;
  final cateogryList = <CategoryList>[].obs;
  final RxnInt selectedIndex = RxnInt();

  // Observable cart count
  final RxInt cartCount = 0.obs;

  // Hive box key
  static const String cartBoxName = "cartBox";
  static const String cartCountKey = "cartCount";

  late Box _cartBox;
  final RxBool isBoxReady = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initHive();
    selectedIndex.listen((index) {
      getProductList();
    });
  }

  Future<void> _initHive() async {
    if (!isBoxReady.value) {
      if (!Hive.isBoxOpen(cartBoxName)) {
        _cartBox = await Hive.openBox(cartBoxName);
      } else {
        _cartBox = Hive.box(cartBoxName);
      }
      cartCount.value = _cartBox.get(cartCountKey, defaultValue: 0);
      isBoxReady.value = true;
    }
  }

 final RxMap<String, int> productCartCounts = <String, int>{}.obs;

  void incrementProductCount(String slug) {
    productCartCounts[slug] = (productCartCounts[slug] ?? 0) + 1;
  }

  void decrementProductCount(String slug) {
    if ((productCartCounts[slug] ?? 0) > 0) {
      productCartCounts[slug] = productCartCounts[slug]! - 1;
      if (productCartCounts[slug] == 0) productCartCounts.remove(slug);
    }
  }

  int getProductCount(String slug) {
    return productCartCounts[slug] ?? 0;
  }

  Future<void> getProductList() async {
    isLoading.value = true;
    productlistResponse.value = ApiResponse.loading();

    try {
      final result = await dashboardRepository.productList(selectedIndex.value);
      if (result.state == ResponseState.completed && result.data != null) {
        final List<dynamic> rawList = result.data as List<dynamic>;
        final productlist = rawList
            .map((json) => ProductList.fromJson(json as Map<String, dynamic>))
            .toList();

        productList.value = productlist;

        productlistResponse.value = ApiResponse.completed(productlist);
      } else {
        productlistResponse.value = ApiResponse.error(result.failure!);
      }
    } catch (e) {
      productlistResponse.value = ApiResponse.error(
        MainFailure(message: e.toString()),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getCategoryList() async {
    isLoading.value = true;
    categorylistResponse.value = ApiResponse.loading();

    try {
      final result = await dashboardRepository.categoryList();
      if (result.state == ResponseState.completed && result.data != null) {
        final List<dynamic> rawList = result.data as List<dynamic>;
        final categorylist = rawList
            .map((json) => CategoryList.fromJson(json as Map<String, dynamic>))
            .toList();

        cateogryList.value = categorylist;

        categorylistResponse.value = ApiResponse.completed(categorylist);
      } else {
        categorylistResponse.value = ApiResponse.error(result.failure!);
      }
    } catch (e) {
      categorylistResponse.value = ApiResponse.error(
        MainFailure(message: e.toString()),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
