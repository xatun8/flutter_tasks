import 'package:dio/dio.dart';

import '../model/product_card_model.dart';
import 'dio_client.dart';

class ProductService {
  final Dio _dio = DioClient().dio;

  Future<List<Product>> fetchProducts() async {
    try {
      final Response response = await _dio.get('/products');

      if (response.statusCode == 200) {
        final data = response.data;
        final List fetched = data['products'];
        return fetched.map((e) => Product.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } on DioException catch (e) {
      final message = e.response != null
          ? 'Dio error: ${e.response?.statusCode} - ${e.response?.statusMessage}'
          : 'Connection error: ${e.message}';
      throw Exception(message);
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
