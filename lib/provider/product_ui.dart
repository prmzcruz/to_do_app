import 'package:flutter/material.dart';
import 'package:interview_project/provider/product_provider.dart';
import 'package:provider/provider.dart';

class product_provider_ui extends StatefulWidget {
  const product_provider_ui({super.key});

  @override
  State<product_provider_ui> createState() => _product_provider_uiState();
}

class _product_provider_uiState extends State<product_provider_ui> {
  @override
  void initState() {
    super.initState();
    //Future.microtask(()=>Provider.of<Productprovider>(context,listen: false).fetchproduct());
    Provider.of<Productprovider>(context, listen: false).fetchproduct();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Productprovider>(context);
    return Scaffold(
        body: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: provider.product.length,
                itemBuilder: (BuildContext context, int index) {
                  final item = provider.product[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      leading: Image.network(item.thumbnail.toString()),
                      title: Text(item.title.toString()),
                      subtitle: Text(item.brand.toString()),
                      trailing: Text('rating ${item.rating}'),
                    ),
                  );
                }));
  }
}
