
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:interview_project/model/product_model.dart';

class repository_Riverpod{

  Future<Product> fetchproduct() async{

    final uri = Uri.parse('https://dummyjson.com/products');

    final response = await http.get(uri);

    if(response.statusCode == 200){

      final jsonres = jsonDecode(response.body);

      final productres = Product.fromJson(jsonres);

      return productres;

    }else{
      throw Exception('Failed to load product');
    }
  }
}