import 'dart:async';

import 'package:demo_apps/pages/auth/verification_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../routes/route_name.dart';

class Password extends StatefulWidget {
  const Password({super.key});

  @override
  State<Password> createState() => _PasswordState();
}

class _PasswordState extends State<Password> {
  final GlobalKey<FormState> _formKey1 = GlobalKey<FormState>();
  final TextEditingController _currentPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formKey1,
              child: Center(
                child: Column(
                  children: [
                    Text(
                      'New Password',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 38),
                    SvgPicture.asset("assets/Image.svg"),
                    SizedBox(height: 46),
                    TextFormField(
                      controller: _currentPasswordController,
                      decoration: InputDecoration(
                        label: Text(
                          'New Password',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        hint: Text('Password'),
                        border: OutlineInputBorder(),
                      ),
                      obscureText: true,
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: _currentPasswordController,
                      validator: (v) {
                        if (_currentPasswordController.text != v) {
                          return 'Password not match';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        label: Text(
                          'Confirm Password',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        hint: Text('Password'),
                        border: OutlineInputBorder(),
                      ),
                      obscureText: true,
                    ),
                    SizedBox(height: 120),
                    Text(
                      'please write your new password',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 25),
                    CustomButton(
                      title: 'Login',
                      onPressed: () {
                        if (_formKey1.currentState!.validate()) {
                          print('Login success');
                          Get.toNamed(RouteName.mainpage);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
