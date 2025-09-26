import 'package:flutter/material.dart';
import 'Product.dart';
import '_payment_cart_model.dart';

class Res {
  static const String door = "assets/images/door.jpg";
  static const String pipe = "assets/images/pipe.png";
  static const String profile = "assets/images/profile.jpg";
  static const String roof = "assets/images/roof.png";
  static const String window = "assets/images/window.png";

  static List<Product> fetchProducts() {
    List<Product> productList = [];
    Color pickerColor = Color(4282661449);
    String description =
        "A product description is the marketing copy that explains what a product is and why it’s worth purchasing. The purpose of a product description is to supply customers with important information about the features and benefits of the product so they’re compelled to buy" ;
    Color newColor;
    productList.add(Product(
        color: Colors.amber.shade900,
        count: "3",
        description: description,
        image: Res.profile,
        info: "",
        price: "5000",
        size: "23/56",
        tag: "",
        title: "Profile"));
    productList.add(Product(
        color: Colors.lightBlue.shade500,
        count: "1",
        description: description,
        image: Res.roof,
        info: "",
        price: "4000",
        size: "43/506",
        tag: "",
        title: "Roof"));
    productList.add(Product(
        color: Colors.yellow.shade800,
        count: "30",
        description: description,
        image: Res.door,
        info: "",
        price: "500",
        size: "23/56",
        tag: "",
        title: "Door"));
    productList.add(Product(
        color: Colors.pink,
        count: "5",
        description: description,
        image: Res.pipe,
        info: "",
        price: "500",
        size: "23/56",
        tag: "",
        title: "Pipe"));
    productList.add(Product(
        color: Colors.teal,
        count: "5",
        description: description,
        image: Res.window,
        info: "",
        price: "500",
        size: "23/56",
        tag: "",
        title: "Window"));
    return productList;
  }

  static List<PayCard> getPaymentTypes() {
    List<PayCard> cards = [];
    cards.add(PayCard(
        title: "Net Banking",
        description: "Pay bill using card",
        image: "assets/images/paycard.png"));
    cards.add(PayCard(
        title: "Credit Card",
        description: "Pay bill using card",
        image: "assets/images/paycard.png"));
    cards.add(PayCard(
        title: "Debit Card",
        description: "Pay bill using card",
        image: "assets/images/paycard.png"));
    cards.add(PayCard(
        title: "Wallet pay",
        description: "Pay bill using card",
        image: "assets/images/paycard.png"));
    return cards;
  }
}
