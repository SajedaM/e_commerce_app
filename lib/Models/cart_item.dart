import 'package:e_commerce_app/Models/product.dart';

class CartItem {
  final Product product;
   int quantity;

  CartItem({
     required this.product,
     required this.quantity
  });
  factory CartItem.fromjson(Map<String,dynamic>json){
    return CartItem(
        product: json['product'],
        quantity: json['quantity']
    );
  }
}
