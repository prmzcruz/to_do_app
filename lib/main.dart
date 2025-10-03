import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:interview_project/bloc/bloc.dart';
import 'package:interview_project/bloc/event.dart';
import 'package:interview_project/bloc/product_ui.dart';
import 'package:interview_project/bloc/repository_bloc.dart';
import 'package:interview_project/product_using_model.dart';
import 'package:interview_project/provider/product_provider.dart';
import 'package:interview_project/provider/product_ui.dart';
import 'package:interview_project/riverpod/product_riverpod_ui.dart';
import 'package:interview_project/sample_ui.dart';
import 'package:interview_project/to_do/task_ui.dart';
import 'package:provider/provider.dart';

import 'getx/product_getx_ui.dart';
import 'home_pag.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  final ProductRepository repository = ProductRepository();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // home:  BlocProvider(
      //     create: (context)=> ProductBloc(repository)..add(LoadProducts()),//bloc
      //     child: product_ui()),
      home: TaskUi(),
    );
  }
}

