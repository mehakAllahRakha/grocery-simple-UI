import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  //List of item on Sale
  final List _shopItems = [
    //item name, price ,image ,path ,color
    ["Avacado", "4.00", "asset/images/avocado.jpg", Colors.green],
    ["mango", "4.00", "asset/images/melon.jpg", Colors.green],

    ["Strawberry", "4.00", "asset/images/strawberry.jpg", Colors.red],

    ["Kiwi", "4.00", "asset/images/kiwi.jpg", Colors.brown],
  ];
  //list of cart items
  List cartItems = [];
  get shopItems => _shopItems;
  get cartItem => cartItems;
  //add items to cart
  void addItemToCart(int index) {
    cartItem.add(_shopItems[index]);
    notifyListeners();
  }

  //remove item from cart
  void removeItemsFromCart(int index) {
    cartItems.removeAt(index);
    notifyListeners();
  }

  //calculate total price
  String calculateTotal() {
    double totalPrice = 0;
    for (int i = 0; i < cartItems.length; i++) {
      totalPrice += double.parse(cartItems[i][1]);
    }
    return totalPrice.toStringAsFixed(2);
  }
}
