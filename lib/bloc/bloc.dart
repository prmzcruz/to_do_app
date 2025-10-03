

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview_project/bloc/event.dart';
import 'package:interview_project/bloc/repository_bloc.dart';
import 'package:interview_project/bloc/state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  ProductBloc(this.repository) : super(ProductInitial()) {
    on<LoadProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        final productResponse = await repository.fetchProducts();
        emit(ProductLoaded(productResponse.products ?? []));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });
  }
}

