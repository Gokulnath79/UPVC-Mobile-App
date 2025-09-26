import 'package:flutter/cupertino.dart';
import 'package:fluttere_commerce_app/screen/login/login_page.dart';
import 'package:get/get.dart';

import '../../cart/cart_page.dart';

Row buildActionBar() {
  return Row(
    children: [
      const Text(
        'Discover',
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),
      const Spacer(),
      GestureDetector(
        onTap: () => Get.to(const CartPage()),
        //onTap: () => Get.to(CartPage()),
        child: const Icon(
          CupertinoIcons.cart,
          size: 45,
        ),
      ),
      const Spacer(),
      GestureDetector(
        onTap: () => Get.to(const LoginScreen()),
        child: const Icon(
          CupertinoIcons.profile_circled,
          size: 45,
        ),
      ),
    ],
  );
}
