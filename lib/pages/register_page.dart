import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:register/components/mybutton.dart';
import 'package:register/components/mytextfield.dart';
import 'package:register/components/square_tile.dart';
import 'package:register/pages/login_page.dart';
import 'package:register/services/authentication.dart';

class RegisterPage extends StatefulWidget {
  final Function()? onTap;
  const RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Global key for the form
  final _formKey = GlobalKey<FormState>();

  //text editing controller
  final userController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  //hide password
  bool passwordObscured = true;

  void password() {
    setState(() {
      passwordObscured = !passwordObscured;
    });
  }

  void login() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginPage(onTap: () {})),
    );
  }

  //user register
  void userRegister() async {
    if (!_formKey.currentState!.validate()) {
      // If validation fails, the validator message will appear,
      // and we stop the function here.
      return;
    }

    // show loading circle
    showDialog(
      context: context,
      builder: (context) {
        return Center(child: CircularProgressIndicator());
      },
    );
    // Try to create user
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      // Successfully signed in, pop the loading circle
      if (mounted) {
        Navigator.pop(context);
      }
    } on FirebaseAuthException catch (e) {
      (e);
    }
  }

  // Signin with google account
  Future<void> signInWithGoogle() async {
    final auth = Authentication();
    await auth.initialize(); // Ensure initialized (from Authentication class)
    final user = await auth.signInWithGoogle();
    if (user != null && mounted) {
      // Success: Navigate or update UI
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Signed in with Google!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  //logo
                  SizedBox(height: 50),
                  Icon(Icons.lock, size: 100),

                  // welcome back
                  SizedBox(height: 50),
                  Text(
                    "Welcome to your register accound!",
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                  //user textfield
                  SizedBox(height: 25),
                  MyTextField(
                    controller: userController,
                    hintText: "Username",
                    obscreText: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Username.';
                      }
                      return null;
                    },
                  ),

                  // email textfield
                  SizedBox(height: 10),
                  MyTextField(
                    controller: emailController,
                    hintText: "Email",
                    obscreText: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email.';
                      }
                      // Simple email format check
                      if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                        return 'Please enter a valid email address.';
                      }
                      return null; // Return null if validation passes
                    },
                  ),

                  // password textfield
                  SizedBox(height: 10),
                  MyTextField(
                    controller: passwordController,
                    hintText: "Password",
                    obscreText: passwordObscured,
                    suffixIcon: IconButton(
                      onPressed: password,
                      icon: Icon(
                        passwordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey[600],
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password.';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters.';
                      }
                      return null; // Return null if validation passes
                    },
                  ),

                  //confirm password textfield
                  SizedBox(height: 10),
                  MyTextField(
                    controller: confirmPasswordController,
                    hintText: "Confirm Password",
                    obscreText: passwordObscured,
                    suffixIcon: IconButton(
                      onPressed: password,
                      icon: Icon(
                        passwordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey[600],
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password.';
                      }
                      if (value != passwordController.text) {
                        return 'Password and Confirm password must be matching.';
                      }
                      return null; // Return null if validation passes
                    },
                  ),

                  // sign in button
                  SizedBox(height: 25),
                  MyButton(onTap: userRegister, text: "Sign Up"),

                  // or continue with
                  SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      children: [
                        Expanded(
                          child: Divider(
                            thickness: 0.5,
                            color: Colors.grey[400],
                          ),
                        ),
                        Text(
                          "Or Continue with",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                        Expanded(
                          child: Divider(
                            thickness: 0.5,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // google + apple sigin buttons
                  SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SquareTile(
                        onTap: signInWithGoogle,
                        imagePath: 'assets/images/google.png',
                      ),
                      SizedBox(width: 10),
                      SquareTile(
                        onTap: () {},
                        imagePath: 'assets/images/apple.png',
                      ),
                    ],
                  ),

                  // not a memeber, register now
                  SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                      SizedBox(width: 5),
                      GestureDetector(
                        onTap: widget.onTap,
                        child: Text(
                          "Login now",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
