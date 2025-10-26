import 'package:get/get.dart';
import '../../data/models/order_model.dart';
import '../../data/providers/laundry_http_provider.dart';
import '../../data/providers/laundry_dio_provider.dart';

class LaundryController extends GetxController {
  var orders = <OrderModel>[].obs;
  var isLoading = false.obs;

  final LaundryHttpProvider _httpProvider = LaundryHttpProvider();
  final LaundryDioProvider _dioProvider = LaundryDioProvider();

  // 🔹 HTTP
  Future<void> fetchDataHttp() async {
    try {
      isLoading(true);
      final data = await _httpProvider.fetchOrderLaundryData();
      orders.assignAll(data);
    } catch (e) {
      Get.snackbar("Error HTTP", e.toString());
    } finally {
      isLoading(false);
    }
  }

  // 🔹 DIO
  Future<void> fetchDataDio() async {
    try {
      isLoading(true);
      final data = await _dioProvider.fetchLaundryData();
      orders.assignAll(data);
    } catch (e) {
      Get.snackbar("Error Dio", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
