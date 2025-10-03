import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interview_project/model/product_model.dart';
import 'package:interview_project/riverpod/repository_riverpod.dart';

final product_repository_riverpod = Provider<repository_Riverpod>((ref)=>repository_Riverpod());

final product_provider = FutureProvider<List<Products>>((ref) async{

  final repo = ref.watch(product_repository_riverpod);

  final product = await repo.fetchproduct();

  return product.products ?? [];
});