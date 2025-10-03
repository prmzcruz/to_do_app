
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_project/getx/product_getx_controller.dart';

class Product_page extends StatelessWidget {

  final product_controller controller = Get.put(product_controller());

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: const Text("Products (Getx)")),
      body: Obx((){
        if(controller.isloading.value){
          return const Center(child: CircularProgressIndicator());
        }
        if(controller.products.isEmpty){
          return const Text('No data available');
        }
        return ListView.builder(
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: Image.network(
                  product.thumbnail ?? '',
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                title: Text(product.title ?? ''),
                subtitle: Text("Brand: ${product.brand}\nPrice: \$${product.price}"),
                trailing: Text("⭐ ${product.rating}"),
              ),
            );
          },
        );
      }),
    );
  }
}
