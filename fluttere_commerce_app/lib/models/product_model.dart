// ignore: file_names
import 'package:flutter/material.dart';

class Productmodel {
  String? uid;
  // String? Username;
  // String? Address;
  String? title;
  String? price;

  Productmodel({
    this.uid,
    // this.Username,
    // this.Address,
     this.title,
    this.price,
  });

  factory Productmodel.fromMap(map) {
    return Productmodel(
        uid: map['uid'],
        // Username: map['Username'],
        // Address: map['Address'],
        title: map['title'],
        price: map['price']);
  }

  Map<String,dynamic> tomap(){
    return{
      'uid':uid,
      // 'Username':Username,
      // 'Address':Address,
      'title':title,
      'price':price,
    };
  }

  Map<String, dynamic> Json(){
    return{
      'uid':uid,
      // 'Username':Username,
      // 'Address':Address,
      'title':title,
      'price':price,
    };
  }
}
