import 'dart:convert';
import 'package:e_commerce_app/Models/cart_item.dart';
import 'package:e_commerce_app/Models/product.dart';
import 'package:http/http.dart'as http;


  class ProductService {
   String _baseUrl = "http://fakestoreapi.com";

    Future<List<Product>> fetchProducts() async {
    final response = await http.get(
    Uri.parse("$_baseUrl/products")
    );
  //uri related convert json to object
    if (response.statusCode == 200) {
     final List data = jsonDecode(response.body);
     return data.map((e) => Product.fromJson(e)).toList();
      } else {
      throw Exception("Failed to fetch products. Status Code: ${response.statusCode}");
      }
      }


//add product in cart
   Future<CartItem> addToCart(Product product,int quantity) async {
     final response = await http.post(
      Uri.parse("$_baseUrl/carts"),
     headers: {
        "Content type":"application /json",
     },

  body: jsonEncode({
    "product": product.toJson(),
    "quantity": quantity,
    })
   );
  if (response.statusCode == 200 || response.statusCode ==201) {
   return CartItem.fromjson(jsonDecode(response.body));
   } else {
   throw Exception("Failed to add to cart. Status Code: ${response.statusCode}");
  }
  }
  }

