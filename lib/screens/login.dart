import 'package:chat_app/constans.dart';
import 'package:chat_app/helper/snackbar.dart';
import 'package:chat_app/screens/chat_page.dart';
import 'package:chat_app/screens/register.dart';
import 'package:chat_app/widgets/custom_button.dart';
import 'package:chat_app/widgets/custom_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class Login extends StatefulWidget {
  const Login({super.key});
  static String id = "login";

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  GlobalKey<FormState> formkey = GlobalKey();
  bool isloading = false;
  String? email;
  String? password;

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
              // to make the screen scrollable when the keyboard appears
              children: [
                SizedBox(height: 75),
                Container(
                  height: 100,
                  child: Image.asset('assets/images/scholar.png'),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "madrasati+",
                      style: TextStyle(
                        fontFamily: 'pacifico',
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 75),
                Text("LOGIN"),
                custom_textformfield(
                  hint: "username",
                  onchanged: (value) {
                    email = value;
                  },
                ),
                Container(height: 10),

                custom_textformfield(
                  obscure: true,
                  hint: "password",
                  onchanged: (value) {
                    password = value;
                  },
                ),
                Container(height: 10),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),

                    color: Colors.white,
                  ),
                  width: double.infinity,
                  height: 30,
                  child: CustomButton(
                    name: "login",

                    ontap: () async {
                      try {
                        setState(() {
                          isloading = true;
                        });
                        await login();

                        Navigator.pushNamed(
                          context,
                          ChatPage.id,
                          arguments: email,
                        );
                      } on FirebaseAuthException catch (e) {
                        if (e.code == "invalid-credential") {
                          showsnackbar(
                            context,
                            message: "Wrong email or password.",
                          );
                        } else {
                          print(e);
                          showsnackbar(
                            context,
                            message: "An error occurred. Please try again.",
                          );
                        }
                      }
                      isloading = false;
                      setState(() {});
                    },
                  ),
                ),
                Container(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account?"),

                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, Register.id);
                      },
                      child: Text("Sign up"),
                    ),
                  ],
                ),
                SizedBox(height: 75),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> login() async {
    UserCredential user = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email!, password: password!);
  }
}
