import 'package:firebase_2/wrapper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class Verify extends StatefulWidget {
  const Verify({super.key});

  @override
  State<Verify> createState() => _VerifyState();
}

class _VerifyState extends State<Verify> {

  @override
  void initState() {
    // TODO: implement initState
    sendverifylink();
    super.initState();
  }

  Future<void> sendverifylink() async{

        final user=FirebaseAuth.instance.currentUser!;
        await user.sendEmailVerification().then((value) {
          // Handle the result if needed
          Get.snackbar('Link sent', 'A verification link has been sent to your email.', margin: EdgeInsets.all(30), snackPosition: SnackPosition.BOTTOM);
        });

      }

      Future<void> reload() async{

      await FirebaseAuth.instance.currentUser!.reload().then((value) => {Get.offAll(Wrapper())});
      }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Verify Email"),),
      body: Padding(padding: EdgeInsets.all(28),
        child: Text("Please check your email for a verification link."),
      ),

      floatingActionButton: FloatingActionButton(onPressed: (()=>reload()),
      child: Icon(Icons.restart_alt_rounded),
      ),
    );
  }
}