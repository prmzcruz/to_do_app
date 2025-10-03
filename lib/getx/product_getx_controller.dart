
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:interview_project/model/product_model.dart';

class product_controller extends GetxController{

  var products = <Products>[].obs;
  
  var isloading = true.obs;
  
  @override
  void onInit() {
    super.onInit();
    fetchproduct();
  }
  
  
  Future<void> fetchproduct() async{
    try{
      isloading(true);

      final response = await http.get(Uri.parse('https://dummyjson.com/products'));

      if(response.statusCode == 200){

        final data = jsonDecode(response.body);

        final List list = data['products'];

        products.value = list.map((e)=> Products.fromJson(e)).toList();
      }else{
        Get.snackbar("Error","Failed to load products");
      }
    }catch(e){
      Get.snackbar("Error","${e.toString()}");
    }finally{
      isloading(false);
    }
    
  }
}