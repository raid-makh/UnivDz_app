import 'package:flutter/material.dart';
import 'package:univdz/models/bottom_nav_bar.dart';
import 'package:univdz/screens/library/new_library.dart';
import 'package:univdz/screens/signup/signup.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscurePassword = true;
  final _formGlobalKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';
  final RegExp _emailRegExp = RegExp(
    r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+"
    r"@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?"
    r"(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$",
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(left: 15),
            child: Text(
              "Hi, Welcome Back!",
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            padding: EdgeInsets.only(left: 15),
            child: Text(
              "Sign in to your account.",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w200),
            ),
          ),
          SizedBox(height: 60),
          Form(
            key: _formGlobalKey,
            child: Column(
              children: [
                Container(
                  width: 370,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          filled: true,
                          fillColor: Colors.grey[300],
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 0,
                              color: Colors.grey[300]!,
                            ),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 0,
                              color: Colors.grey[300]!,
                            ),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          label: Text("Email"),
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "You must enter a value for email";
                          } else if (!_emailRegExp.hasMatch(value)) {
                            return "Enter a valid email address";
                          }
                        },
                        onSaved: (value) {
                          _email = value!;
                        },
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          filled: true,
                          fillColor: Colors.grey[300],
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 0,
                              color: Colors.grey[300]!,
                            ),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 0,
                              color: Colors.grey[300]!,
                            ),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          label: Text("Password"),
                          prefixIcon: Icon(Icons.password_outlined),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                          ),
                        ),
                        onSaved: (value) {
                          _password = value!;
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 35),
                Row(
                  children: [
                    Expanded(child: SizedBox()),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forget Password?",
                        style: TextStyle(color: Color.fromRGBO(12, 74, 255, 1)),
                      ),
                    ),
                    Container(width: 20),
                  ],
                ),
                SizedBox(height: 35),
                SizedBox(
                  height: 52,
                  width: 350,
                  child: FilledButton(
                    onPressed: () {
                      if (_formGlobalKey.currentState!.validate()) {
                        _formGlobalKey.currentState!.save();
                      }
                      if (_email == "raid@gmail.com" && _password == "123") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) {
                              return BottomNavBar();
                            },
                          ),
                        );
                      }
                    },
                    child: Text("Login", style: TextStyle(fontSize: 18)),
                    style: FilledButton.styleFrom(
                      backgroundColor: Color.fromRGBO(12, 74, 255, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 35),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have account?"),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (ctx) => Signup()),
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(color: Color.fromRGBO(12, 74, 255, 1)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white,
    );
  }
}
