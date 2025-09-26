
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';

import '../../constant.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Color.kPrimaryColor,
      appBar: AppBar(
        elevation: 0,
        brightness: Brightness.light,
        title:const Text(
          "Order Details",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.arrow_back,
            size: 20,
            color: Colors.black,
          ),
        ),
      ),
      body: Center(
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection("product")                    
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return GestureDetector(
                      onTap: () {
                        //Fluttertoast.showToast(msg: "Personnel Verified");
                      },
                      child: ListView.builder(
                        scrollDirection: Axis.vertical,
                        shrinkWrap: true,
                        itemCount: snapshot.data?.docs.length,
                        itemBuilder: (BuildContext context, index) {
                          QueryDocumentSnapshot<Object?>? documentSnapshot =
                              snapshot.data?.docs[index];
                          return Card(
                            child: Dismissible(
                              key: Key(index.toString()),
                              child: Card(
                                elevation: 4,
                                child: ListTile(
                                  //leading:Image.network(documentSnapshot!['url']),
                                  title: Text((documentSnapshot != null)
                                      ? (documentSnapshot["title"])
                                      : ""),
                                  subtitle: Text((documentSnapshot != null)
                                      ? ((documentSnapshot["price"] != null)
                                          ? documentSnapshot["price"]
                                          : "")
                                      : ""),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  } else if (snapshot.hasData || snapshot.data != null) {
                    return Text('Something went wrong');
                  }
                  return Column();
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
