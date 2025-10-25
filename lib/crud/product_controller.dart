import 'dart:convert';

import 'package:api_practice/crud/utils/url.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'model/product_model.dart';

class ProductController {
  List<Data> product = [];

  Future fetchProduct() async {
    final response = await http.get(Uri.parse(Url.productUrl));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      ProductModel model = ProductModel.fromJson(data);
      product = model.data ?? [];
    }
  }

  Future<bool> DeleteProduct(String id) async {
    final response = await http.get(Uri.parse(Url.deleteProductUrl(id)));
    print(response.statusCode);
    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> CreateProduct(
    String name,
    String img,
    int qty,
    int price,
  ) async {
    int totalPrice = qty * price;
    final response = await http.post(
      Uri.parse(Url.createProduct),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "ProductName": name,
        "ProductCode": DateTime.now().microsecondsSinceEpoch,
        "Img": img,
        "Qty": qty,
        "UnitPrice": price,
        "TotalPrice": totalPrice,
      }),
    );
    print(response.statusCode);
    if (response.statusCode == 200) {
      await fetchProduct();
      return true;
    } else {
      return false;
    }
  }

  Future<bool> updateProduct(
    String name,
    String img,
    int qty,
    int price,
    String id,
  ) async {
    int totalPrice = qty * price;
    final response = await http.post(
      Uri.parse(Url.updateProduct(id)),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "ProductName": name,
        "ProductCode": DateTime.now().microsecondsSinceEpoch,
        "Img": img,
        "Qty": qty,
        "UnitPrice": price,
        "TotalPrice": totalPrice,
      }),
    );
    print(response.statusCode);
    if (response.statusCode == 200) {
      await fetchProduct();
      return true;
    } else {
      return false;
    }
  }
}
