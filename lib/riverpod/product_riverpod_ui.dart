import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interview_project/riverpod/provider_riverpod.dart';

class product_riverpod_ui extends ConsumerWidget {
  const product_riverpod_ui({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final product = ref.watch(product_provider);
    return Scaffold(
      appBar: AppBar(title: const Text('products')),
      body: product.when(data: (products) {
        return ListView.builder(
            itemCount: products.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Image.network(products[index].thumbnail.toString()),
                  title: Text(products[index].title.toString()),
                  subtitle: Text(products[index].brand.toString()),
                  trailing: Text('rating ${products[index].rating}'),
                ),
              );
            });
      }, error: (Object error, StackTrace stackTrace) {
        return const Text('error');
      }, loading: () {
        return const Center(child: CircularProgressIndicator());
      }),
    );
  }
}
