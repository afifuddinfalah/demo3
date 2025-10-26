import 'package:dio/dio.dart';
import '../models/order_model.dart';

class LaundryDioProvider {
  final Dio _dio = Dio(
    BaseOptions(
      headers: {
        'Accept': 'application/json',
        'User-Agent':
            'Mozilla/5.0 (compatible; FlutterApp/1.0; +https://flutter.dev)',
      },
      validateStatus: (status) => status! < 500,
    ),
  );

  Future<List<OrderModel>> fetchLaundryData() async {
    try {
      final response = await _dio.get(
        'https://68fdc5f27c700772bb11e2b8.mockapi.io/orders',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data
            .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Gagal memuat data Dio: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan Dio: $e');
    }
  }
}
