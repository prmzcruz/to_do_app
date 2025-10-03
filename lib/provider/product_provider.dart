import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../model/product_model.dart';

class Productprovider extends ChangeNotifier {
  List<Products> product = [];
  bool isLoading = false;

  List<Products> get getproduct => product;
  bool get isloading => isLoading;

  Future<void> fetchproduct() async {
    isLoading = true;
    notifyListeners();

    final uri = Uri.parse('https://dummyjson.com/products');

    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonres = jsonDecode(response.body);

        final productsres = Product.fromJson(jsonres);

        product = productsres.products!;
      }
    } catch (e) {
      print(e);
    }

    isLoading = false;
    notifyListeners();
  }
}
