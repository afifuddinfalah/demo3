import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order_model.dart';

class LaundryHttpProvider {
  Future<List<OrderModel>> fetchOrderLaundryData() async {
    final url = Uri.parse('https://68fdc5f27c700772bb11e2b8.mockapi.io/orders');

    try {
      final response = await http.get(
        url,
        headers: {
          'Accept': 'application/json',
          'Accept-Encoding': 'gzip, deflate, br',
          'Connection': 'keep-alive',
          'User-Agent':
              'Mozilla/5.0 (Windows NT 10.0; Win64; x64) '
              'AppleWebKit/537.36 (KHTML, like Gecko) '
              'Chrome/110.0.0.0 Safari/537.36',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data
            .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Gagal memuat data HTTP: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan HTTP: $e');
    }
  }
}
