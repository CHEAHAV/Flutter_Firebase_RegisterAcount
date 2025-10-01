import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProductPage extends StatelessWidget {
   ProductPage({super.key});

  //current useremail login
  final user = FirebaseAuth.instance.currentUser;

  //sign user out
  void signUserOut() {
    FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: signUserOut, icon: Icon(Icons.logout))],
      ),
      body: Center(
        child: Text(
          "My products! and Useremail login is : ${user != null ? user!.email : 'No user logged in'}",
        ),
      ),
    );
  }
}
