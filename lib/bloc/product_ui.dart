import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview_project/bloc/bloc.dart';
import 'package:interview_project/bloc/state.dart';

class product_ui extends StatelessWidget {
  const product_ui({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products (BLoC)")),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductLoaded) {
            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (_, index) {
                final item = state.products[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.network(
                      item.thumbnail ?? "",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(item.title ?? ""),
                    subtitle: Text(
                      "Brand: ${item.brand ?? 'N/A'}\nPrice: \$${item.price?.toStringAsFixed(2) ?? '0.00'}",
                    ),
                    trailing: Text("⭐ ${item.rating ?? 0}"),
                  ),
                );
              },
            );
          } else if (state is ProductError) {
            return Center(child: Text("Error: ${state.message}"));
          }
          return const Center(child: Text("Press button to load products"));
        },
      ),
    );
  }
}