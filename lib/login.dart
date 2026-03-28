import 'package:firebase_2/forgot.dart';
import 'package:firebase_2/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();

  bool isloading=false;

  Future<void> signIn() async{
    setState(() {
      isloading = true;
    });
    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email.text, password: password.text);

    }on FirebaseAuthException catch(e){
      Get.snackbar("Error message", e.code);
    } catch(e){
      Get.snackbar("Error message", e.toString());
    }
    setState(() {
      isloading = false;
    });

  }
  @override
  Widget build(BuildContext context) {
    return isloading ? Center(child: CircularProgressIndicator()) : Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: email,
              decoration: InputDecoration(
                hintText: 'Enter Email',
              ),
            ),
            TextField(
              controller: password,
              decoration: InputDecoration(
                hintText: 'Enter Password',
              ),
              obscureText: true,
            ),
            ElevatedButton(onPressed: (() => signIn()), child: Text("Login")),
            SizedBox(height: 30),
            ElevatedButton(onPressed: (() => Get.to(Signup())), child: Text("Register now")),
            SizedBox(height: 30),
            ElevatedButton(onPressed: (() => Get.to(Forgot())), child: Text("Forgot Password?"))
          ],
        ),
      ),
    );
  }
}