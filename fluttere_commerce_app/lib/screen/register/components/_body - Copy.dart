import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fluttere_commerce_app/components/_close_activity.dart';
import 'package:fluttere_commerce_app/components/_input_fields.dart';
import 'package:fluttere_commerce_app/constant.dart';
import 'package:fluttere_commerce_app/models/_usermodel.dart';
import 'package:fluttere_commerce_app/screen/login/components/_body.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

final _formkey = GlobalKey<FormState>();
final _auth= FirebaseAuth.instance;
final TextEditingController mobileController = new TextEditingController();
final TextEditingController addressController = new TextEditingController();
final TextEditingController usernameController = TextEditingController();
final TextEditingController passwordController = TextEditingController();
final TextEditingController emailController = TextEditingController();

Stack registerBody(context) {
  final deviceWidth = MediaQuery.of(context).size.width;

  return Stack(
    children: [
      Container(
        decoration: boxGradientDecoration(),
      ),
      SafeArea(
          child: GestureDetector(
        onTap: () => Get.back(),
        child: closeActivity(),
      )),
      Center(
        child: Form(
          key: _formkey,
          child: Center(
            child:
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              _iconThumbnail(),
              const SizedBox(height: kSpace),
              SizedBox(
                width: deviceWidth * .80,
                child: TextFormField(
                  autofocus: false,
                  controller: usernameController,
                  validator: (value) {
                    RegExp regExp = RegExp(r'^.{3,}$');
                    if (value!.isEmpty) {
                      return ("Please enter the User Name");
                    }
                    if (!regExp.hasMatch(value)) {
                      return ("Please enter the  vaild User Name");
                    }
                    return null;
                  },
                  onSaved: (value) {
                    usernameController.text = value!;
                  },
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person),
                      contentPadding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                      hintText: "User Name",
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

                // imputFieldLogin('Password'),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: deviceWidth * .80,
                child: TextFormField(
                  autofocus: false,
                  controller: mobileController,
                  validator: (value) {
                    RegExp regExp = RegExp(r'^.{10,}$');
                    if (value!.isEmpty) {
                      return ("Please Enter the Mobile Number");
                    }
                    if (!regExp.hasMatch(value)) {
                      return ("Please enter the  vaild Mobile Number");
                    }
                    return null;
                  },
                  onSaved: (value) {
                    mobileController.text = value!;
                  },
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.phone),
                      contentPadding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                      hintText: "Mobile Number",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      )),
                ),

                //imputFieldLogin('Phonenumber'),
              ),
              const SizedBox(height: 20),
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
                //imputFieldLogin('Email'),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: deviceWidth * .80,
                child: TextFormField(
                  autofocus: false,
                  controller: addressController,
                  validator: (value) {
                    RegExp regExp = RegExp(r'^.{3,}$');
                    if (value!.isEmpty) {
                      return ("Please enter the address");
                    }
                    if (!regExp.hasMatch(value)) {
                      return ("Please enter the  vaild adress");
                    }
                    return null;
                  },
                  onSaved: (value) {
                    addressController.text = value!;
                  },
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.add_reaction),
                      contentPadding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                      hintText: "Address",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      )),
                ),

                //imputFieldLogin('Address'),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                width: (deviceWidth * .50) * .50,
                color: Colors.white,
                height: 45,
                child: 
                 MaterialButton(
                    minWidth: double.infinity,
                    height: 60,
                    onPressed: () {
                      signUp(emailController.text, passwordController.text);
                    },
                    color: Color(0xff0095FF),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text(
                      "Register",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                  ),
                
                // OutlinedButton(
                //   onPressed: () { signUp(emailController.text, passwordController.text);},
                //   child: const Text('Register'),
                // ),
              ),
            ]),
          ),
        ),
      )
    ],
  );
}

void signUp(String email, String password) async {
  print("hello");
  if (_formkey.currentState!.validate()) {
    await _auth
          .createUserWithEmailAndPassword(email: email, password: password)
          .then((value) => {postDetailsToFirestore()})
          .catchError((e) {
        Fluttertoast.showToast(msg: e.message);
      });
  }
}

postDetailsToFirestore() async {
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  User? user = _auth.currentUser;
  Usermodel studentModel = Usermodel();
  studentModel.uid = user?.uid;
  studentModel.username = usernameController.text;
  studentModel.password = passwordController.text;
  studentModel.mobile = mobileController.text;
  studentModel.email = emailController.text;
  studentModel.address = addressController.text;

  await firebaseFirestore
      .collection("user")
      .doc(user!.uid)
      .set(studentModel.tomap());

  Fluttertoast.showToast(msg: "Account Create Successfully");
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
