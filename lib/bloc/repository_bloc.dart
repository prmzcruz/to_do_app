import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/product_model.dart';


class ProductRepository {
  Future<Product> fetchProducts() async {
    final url = Uri.parse("https://dummyjson.com/products");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return Product.fromJson(jsonData);
    } else {
      throw Exception("Failed to load products");
    }
  }
}
