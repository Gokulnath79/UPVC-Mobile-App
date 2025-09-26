import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttere_commerce_app/screen/home/home_page.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../components/_input_fields.dart';
import '../../../components/already_have_an_account_acheck.dart';
import '../../../constant.dart';
import '../../../components/_close_activity.dart';
import 'package:get/get.dart';

import '../../register/register_page.dart';


final _formkey = GlobalKey<FormState>();
final _auth = FirebaseAuth.instance;
final TextEditingController passwordController = TextEditingController();
final TextEditingController emailController = TextEditingController();

Stack loginBody(context) {
  final deviceWidth = MediaQuery.of(context).size.width;

  return Stack(
    children: <Widget>[
      Container(decoration: boxGradientDecoration()),
      // SafeArea(
      //     child: GestureDetector(
      //   onTap: () => Get.back(),
      //   child: closeActivity(),
      // )),
      Center(
        child: Form(
          key: _formkey,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                _iconThumbnail(),
                const SizedBox(height: kSpace),
                SizedBox(
                  width: deviceWidth * .80,
                  child: TextFormField(
                    autofocus: false,
                    controller: emailController,
                    validator: (value) {
                      RegExp regExp = RegExp(
                          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
                      if (value!.isEmpty) {
                        return ("Please Enter the Email");
                      }
                      if (!regExp.hasMatch(value)) {
                        return ("Please enter the  vaild Email");
                      }
                      return null;
                    },
                    onSaved: (value) {
                      emailController.text = value!;
                    },
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email),
                        contentPadding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                        hintText: "Email Id",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        )),
                  ),
                  
                  //imputFieldLogin('Username'),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: deviceWidth * .80,
                  child: TextFormField(
                    autofocus: false,
                    obscureText: true,
                    controller: passwordController,
                    validator: (value) {
                      RegExp regExp = RegExp(r'^.{6,}$');
                      if (value!.isEmpty) {
                        return ("Please enter the Password");
                      }
                      if (!regExp.hasMatch(value)) {
                        return ("Please enter the  vaild password");
                      }
                      return null;
                    },
                    onSaved: (value) {
                      passwordController.text = value!;
                    },
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock),
                        contentPadding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                        hintText: "Password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        )),
                  ),
                  
                  //imputFieldLogin('Password'),
                ),
                const SizedBox(height: 20),
                Container(
                  width: (deviceWidth * .50) * .50,
                  color: Colors.white,
                  height: 45,
                  child: OutlinedButton(
                    //onPressed: () => print('Login btn tapped'),
                    onPressed: () {signIn(emailController.text, passwordController.text,context);},
                    child: const Text('Login'),
                  ),
                ),
                const SizedBox(height: 20,), 
                Container(
                  width: (deviceWidth * .90) * .90,
                  color: Colors.white,
                  height: 30,
                  child: AlreadyHaveAnAccountCheck(
              press: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return const RegisterScreen();
                    },
                  ),
                );
              },
            ),
                  //  OutlinedButton(
                  //   //onPressed: () => print('Login btn tapped'),
                  //   onPressed: () {
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(
                  //         builder: (context) {
                  //           return const RegisterScreen();
                  //         },
                  //       ),
                  //     );
                  //   },
                  //   child: const Text('Register'),
                  // ),
                )
              ],
            ),
          ),
        ),
      ),
    ],
  );
  
}

  void signIn(String email, String password,context) async {
    if (_formkey.currentState!.validate()) {
      await _auth
          .signInWithEmailAndPassword(email: email, password: password)
          .then((uid) => {
                Fluttertoast.showToast(msg: "Login Successfull"),
                  Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return const HomePage();
                    },
                  ),
                )
              })
          .catchError((e) {
        Fluttertoast.showToast(msg: e.message);
      });
    } else {
      Fluttertoast.showToast(msg: "NO User Found");
    }
  }

BoxDecoration boxGradientDecoration() {
  return const BoxDecoration(
    gradient: LinearGradient(
        colors: [
          kPrimaryColor,
          kPrimaryLightColor,
        ],
        begin: FractionalOffset(0.0, 0.0),
        end: FractionalOffset(1.0, 0.0),
        stops: [0.0, 1.0],
        tileMode: TileMode.clamp),
  );
}

CustomInputField imputFieldLogin(field) {
  return CustomInputField(
    null,
    const Icon(
      Icons.person,
      color: Colors.redAccent,
      size: 30,
    ),
    field,
  );
}

Image _iconThumbnail() {
  return Image.asset(
    'assets/images/sofa.png',
    width: 150,
    height: 150,
  );
}
