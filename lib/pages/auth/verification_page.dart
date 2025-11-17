import 'package:demo_apps/routes/route_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' hide TextEditingController;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import '../../controllers/verification_page_controller.dart';

class VerificationPage extends StatelessWidget {
  VerificationPage({super.key});
  TextEditingController _pinPutcontroller = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final VerificationController controller = Get.put(VerificationController());
    return Scaffold(
      backgroundColor: Color(0xFFFEFEFE),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
            child: Form(
              key: _formKey,
              child: Center(
                child: Obx(
                  () => Column(
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      SizedBox(height: 15),
                      Center(
                        child: Text(
                          'Verification Code',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: 58),
                      SvgPicture.asset("assets/Image.svg"),
                      const SizedBox(height: 35),
                      Pinput(
                        controller: _pinPutcontroller,
                        validator: (v) {
                          if (v!.length < 4) {
                            return "Enter your valid code";
                          }
                          return null;
                        },
                        length: 4,
                        defaultPinTheme: PinTheme(
                          height: 98,
                          width: 77,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey),
                          ),
                        ),
                      ),
                      SizedBox(height: 111),
                      controller.enableResend.value
                          ? TextButton(
                              onPressed: () {
                                controller.startTimer();
                              },
                              child: Text('resent code'),
                            )
                          : Center(
                              child: RichText(
                                text: TextSpan(
                                  text:
                                      '00:${controller.secondsRemaining.value}',
                                  style: TextStyle(color: Colors.grey),
                                  children: [
                                    TextSpan(
                                      text: 'resent confirmation code',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                      SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          title: 'Verification Code',
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              Get.toNamed(RouteName.password);
                              print('Success');
                            }
                            // Get.toNamed(RouteName.password);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  CustomButton({super.key, required this.title, required this.onPressed});
  String title;
  Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurpleAccent,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: onPressed,
        child: Text(title, style: TextStyle(fontSize: 17, color: Colors.white)),
      ),
    );
  }
}
