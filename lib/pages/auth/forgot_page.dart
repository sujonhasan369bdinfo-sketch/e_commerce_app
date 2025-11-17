import 'package:demo_apps/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ForgatePage extends StatefulWidget {
  const ForgatePage({super.key});

  @override
  State<ForgatePage> createState() => _ForgatePageState();
}

class _ForgatePageState extends State<ForgatePage> {
  GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  TextEditingController _forgotController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFEFEFE),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 25),
            child: Center(
              child: Column(
                children: [
                  Text(
                    "Forgot Password",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 55),

                  SvgPicture.asset("assets/Image.svg"),
                  SizedBox(height: 65),
                  Form(
                    key: _formkey,
                    child: TextFormField(
                      controller: _forgotController,
                      decoration: InputDecoration(
                        labelText: 'Email Address',
                        hintText: 'Enter your email?',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email";
                        }
                        if (!value.contains('@')) {
                          return "Enter a valid email address";
                        }
                        if (!value.contains('.')) {
                          return "Enter a valid email address";
                        }
                        return null;
                      },
                      keyboardType: TextInputType.emailAddress,
                    ),
                  ),
                  SizedBox(height: 145),
                  Text(
                    'Please write your email to receive a \n confirmation code to set a new password.',
                    style: TextStyle(
                      color: Color(0xff8F959E),
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                  SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurpleAccent,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        if (_formkey.currentState!.validate()) {
                          print('success');
                          Get.toNamed(RouteName.verification);
                        }
                      },
                      child: const Text(
                        "Confirm Mail",
                        style: TextStyle(fontSize: 17, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
