import 'package:chat_app/constans.dart';
import 'package:chat_app/helper/snackbar.dart';
import 'package:chat_app/screens/chat_page.dart';
import 'package:chat_app/widgets/custom_button.dart';
import 'package:chat_app/widgets/custom_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class Register extends StatefulWidget {
  Register({super.key});
  static String id = "register";

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  String? email;

  String? password;

  GlobalKey<FormState> formkey = GlobalKey();

  bool isloading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isloading,
      child: Scaffold(
        backgroundColor: kprimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key: formkey,
            child: ListView(
              children: [
                SizedBox(height: 50),

                Container(
                  child: Image.asset('assets/images/scholar.png'),
                  height: 150,
                ),
                Text(
                  "madrasati+",
                  style: TextStyle(fontFamily: 'pacifico', color: Colors.white),
                ),
                SizedBox(height: 50),
                Text("REGISTER"),

                custom_textformfield(
                  hint: "username",
                  onchanged: (data) {
                    email = data;
                  },
                ),
                Container(height: 10),

                custom_textformfield(
                  hint: "password",
                  onchanged: (data) {
                    password = data;
                  },
                ),
                Container(height: 10),

                CustomButton(
                  name: "register",
                  ontap: () async {
                    if (formkey.currentState!.validate()) {
                      isloading = true;
                      setState(() {});

                      try {
                        await register();
                        Navigator.pushNamed(context, ChatPage.id);
                      } on FirebaseAuthException catch (e) {
                        if (e.code == "weak-passworsd") {
                          showsnackbar(
                            context,
                            message: "the password is weak",
                          );
                        }
                        if (e.code == "email-already-in-use") {
                          showsnackbar(
                            context,
                            message: "the account already exists",
                          );
                        }
                      }
                      isloading = false;

                      setState(() {});
                    } else {}
                  },
                ),
                Container(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("already have an account?"),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text("Sign in"),
                    ),
                  ],
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> register() async {
    UserCredential user = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email!, password: password!);
  }
}
