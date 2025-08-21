import 'package:flutter/material.dart';
import 'package:univdz/screens/login/login_page.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _SignupFormGlobalKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';
  String _ConfirmedPassword = '';
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(left: 15),
            child: Text(
              "Getting Started",
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            padding: EdgeInsets.only(left: 15),
            child: Text(
              "Create an account to continue!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w200),
            ),
          ),
          SizedBox(height: 60),
          Center(
            child: Form(
              key: _SignupFormGlobalKey,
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
                        SizedBox(height: 20),
                        TextFormField(
                          obscureText: _obscureConfirmPassword,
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
                            label: Text("Confirm Password"),
                            prefixIcon: Icon(Icons.password_outlined),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _obscureConfirmPassword =
                                      !_obscureConfirmPassword;
                                });
                              },
                              icon: Icon(
                                _obscureConfirmPassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                            ),
                          ),
                          onSaved: (value) {
                            _ConfirmedPassword = value!;
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Checkbox(
                          activeColor: Color.fromRGBO(12, 74, 255, 1),
                          value: _isChecked,
                          onChanged: (value) {
                            setState(() {
                              _isChecked = !_isChecked;
                            });
                          },
                        ),
                        Expanded(
                          child: Text(
                            "By creating an account, you aggree to our Terms and Conditions",
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 35),
                  SizedBox(
                    height: 52,
                    width: 350,
                    child: FilledButton(
                      onPressed: () {
                        if (_SignupFormGlobalKey.currentState!.validate()) {
                          _SignupFormGlobalKey.currentState!.save();
                        }
                        if (_email == "raid" && _password == "123") {}
                      },
                      child: Text("Sign Up", style: TextStyle(fontSize: 18)),
                      style: FilledButton.styleFrom(
                        backgroundColor: Color.fromRGBO(12, 74, 255, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 35),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Already have an account ?"),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (ctx) => LoginPage()),
                  );
                },
                child: Text(
                  "Login",
                  style: TextStyle(color: Color.fromRGBO(12, 74, 255, 1)),
                ),
              ),
            ],
          ),
        ],
      ),
      backgroundColor: Colors.white,
    );
  }
}
