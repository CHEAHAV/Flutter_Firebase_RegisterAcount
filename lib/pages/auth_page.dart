import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:register/pages/login_or_register_page.dart';
import 'package:register/pages/product_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          //user is loggin
          if (snapshot.hasData) {
            return ProductPage();
          }
          //user is'nt loggin
          else {
            return LoginOrRegisterPage();
          }
        },
      ),
    );
  }
}
