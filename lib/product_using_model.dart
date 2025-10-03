import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:interview_project/model/product_model.dart';
import 'package:http/http.dart' as http;

class product_using_model extends StatefulWidget {
  const product_using_model({super.key});

  @override
  State<product_using_model> createState() => _product_using_modelState();
}

class _product_using_modelState extends State<product_using_model> {
  List<Products> product = [];

  @override
  void initState() {
    super.initState();
    fetchdata();
  }

  Future<void> fetchdata() async {
    final uri = Uri.parse('https://dummyjson.com/products');

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final jsonres = jsonDecode(response.body);

      final prodctres = Product.fromJson(jsonres);

      setState(() {
        product = prodctres.products ?? [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product'),),
      body: product.isEmpty
          ? const Center(
              child: Text('no data'),
            )
          : ListView.builder(
          itemCount: product.length,
          itemBuilder: (BuildContext context, int index) {
              return Card(
                margin: const EdgeInsets.all(8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                ),
                elevation: 4,
                child: ListTile(
                  leading: Image.network(product[index].thumbnail.toString()),
                  title: Text(product[index].title.toString()),
                  subtitle: Text(product[index].brand.toString()),
                  trailing: Text('rating ${product[index].rating}'),
                ),
              );
            }),
    );
  }
}
