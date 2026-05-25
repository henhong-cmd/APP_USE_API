// ignore: file_names
import 'package:flutter/foundation.dart';
import "product_model.dart";
import 'package:http/http.dart' as http;

class ProductService {


  Future<ProductModel> search(
  String title,
) async {

  if (title.isEmpty) {

    return ProductModel(
      products: [],
      total: 0,
      skip: 0,
      limit: 0,
    );
  }

  try {

    http.Response response =
        await http.get(

      Uri.parse(
        "https://dummyjson.com/products/search?q=$title",
      ),
    );

    if (response.statusCode == 200) {

      return compute(
        productModelFromJson,
        response.body,
      );

    } else {

      throw Exception(
        "Error status code: ${response.statusCode}",
      );

    }

  } catch (e) {

    throw Exception(e.toString());

  }
}
  // 
  
//   Future<ProductModel> search(String title) async {

//   try {

//     http.Response response = await http.get(
//       Uri.parse(
//         "https://dummyjson.com/products/search?q=$title",
//       ),
//     );

//     if (response.statusCode == 200) {

//       return compute(
//         productModelFromJson,
//         response.body,
//       );

//     } else {

//       throw Exception(
//         "Error status code: ${response.statusCode}",
//       );

//     }

//   } catch (e) {

//     throw Exception(e.toString());

//   }
// }

  Future<ProductModel> readApiData() async {
    try {
      http.Response response = await http.get(
        Uri.parse("https://dummyjson.com/products"),
      );
      if (response.statusCode == 200) {
        return compute(productModelFromJson, response.body);
      } else {
        throw Exception("Error status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
