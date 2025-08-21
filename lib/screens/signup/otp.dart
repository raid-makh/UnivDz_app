import 'package:flutter/material.dart';

class OTPAuth extends StatefulWidget {
  const OTPAuth({super.key});

  @override
  State<OTPAuth> createState() => _OTPAuthState();
}

class _OTPAuthState extends State<OTPAuth> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 300),
            Text("OTP Authentication"),
            Text("An authentication code has been sent to your email address"),
            Text("xxxxx@xxx.com"),
            SizedBox(height: 20),
            Form(
              child: Column(
                children: [
                  Container(
                    width: 370,
                    child: TextFormField(
                      decoration: InputDecoration(label: Text("OTP code")),
                    ),
                  ),
                  SizedBox(height: 30),
                  FilledButton(onPressed: () {}, child: Text("Continue")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
