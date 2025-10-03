import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  List<dynamic> prodct=[];

  @override
  void initState() {
    super.initState();
    fechdata();
  }

  Future<void>fechdata()async{

    final url = Uri.parse('https://dummyjson.com/products');

    try{
      final response = await http.get(url);

      print('status code -- ${response.statusCode}');

      if(response.statusCode == 200 || response.statusCode == 201){

        final data = jsonDecode(response.body);
        print('data----$data');

        prodct = data['products'];

        log('prodct----${prodct}');
      }else{
        print('Error ---->${response.statusCode}');
      }
    }catch(e){
      print('e $e');
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Center(
            child: ListView.builder(
              itemCount: prodct.length,
              itemBuilder: (BuildContext context, int index) {

                //final item = prodct[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                  child: ListTile(
                    leading: Image.network(
                      prodct[index]['thumbnail'], // ✅ API gives image URL
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(prodct[index]['title']),
                    subtitle: Text(
                        "Brand: ${prodct[index]['brand']} \nPrice: \$${prodct[index]['price']}"),
                    trailing: Text("⭐ ${prodct[index]['rating']}"),
                  ),
                );
              },

            )
        )
    );
  }
}