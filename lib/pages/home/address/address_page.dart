import 'package:demo_apps/controllers/card_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    CardController _controller = Get.put(CardController());
    bool isValue = false;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Address',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
            ),
            SizedBox(height: 132),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Country',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(width: 15),

                  Expanded(
                    child: Text(
                      'City',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                    decoration: InputDecoration(
                      hintText: 'Bangladesh',
                      fillColor: Color(0xffF5F6FA),
                      filled: true,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 15),

                Expanded(
                  child: TextFormField(
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                    decoration: InputDecoration(
                      hintText: 'Sylhet',
                      fillColor: Color(0xffF5F6FA),
                      filled: true,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    'Phone Number',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 17),
                  ),
                ),
                TextFormField(
                  decoration: InputDecoration(
                    fillColor: Color(0xffF5F6FA),
                    filled: true,
                    hintText: '+8801453-352545',
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    'Address',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 17),
                  ),
                ),
                TextFormField(
                  decoration: InputDecoration(
                    fillColor: Color(0xffF5F6FA),
                    filled: true,
                    hintText: 'Chhatak, Sunamgonj 12/8AB',
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Text('Save as primary address', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15,),),
                Spacer(),
                Obx(
                  () => Switch(
                    value: _controller.isCheckedAddress.value,
                    onChanged: (value) {
                      _controller.isCheckedAddress.value = value;
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 209,),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                onPressed: () {
                  Get.back();
                },
                child: Text(
                  'Save Address',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
