import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttere_commerce_app/models/product_model.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../cart/cart_page.dart';
import 'package:get/get.dart';

final _auth = FirebaseAuth.instance;

OutlinedButton btnAddToCart(BuildContext context, product) {
  return OutlinedButton(
      style: OutlinedButton.styleFrom(
          animationDuration: const Duration(seconds: 5),
          backgroundColor: product.color,
          side: const BorderSide(width: 1, color: Colors.white),
          padding: const EdgeInsets.all(10)),
      onPressed: () => {postDetailstoFirebase(product.title,product.price)},
      child: const Text(
        'Order',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ));
}
//  postDetailstoFirebase(String title, String price) async{
//   // FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
//   // User? user = _auth.currentUser;
//   Productmodel productmodel = Productmodel();
//   productmodel.title=title;
//   productmodel.price=price;  

//  }

 postDetailstoFirebase(String title, String price) async {
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  User? user = _auth.currentUser;
  Productmodel studentModel = Productmodel();
  studentModel.uid = user?.uid;
  studentModel.title = title;
  studentModel.price = price;

  await firebaseFirestore
      .collection("product")
      .doc(user!.uid)
      .set(studentModel.tomap());

  Fluttertoast.showToast(msg: "Order Complete Successfully");
}