import 'package:demo_apps/controllers/card_controller.dart';
import 'package:demo_apps/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CardPage extends StatefulWidget {
  const CardPage({super.key});

  @override
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage> {
  CardController _controller = Get.put(CardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(
              height: 380,
              width: double.infinity,

              child: Obx(
                () => ListView.separated(
                  shrinkWrap: true,
                  //physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) => Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0xffF5F6FA),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          _controller.myCardList[index]['ProductImage'],
                          height: 100,
                          width: 100,
                          fit: BoxFit.fill,
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _controller.myCardList[index]['ProductName'],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,

                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "\$${_controller.myCardList[index]['ProductPrice']} (+\$${_controller.myCardList[index]['Tax']})",
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(height: 15),
                              Row(
                                children: [
                                  if (_controller.myCardList[index]['Stock'] != 0)
                                    GestureDetector(
                                      onTap: () {
                                        _controller.Decrement(index);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: Color(0xff8F959E),
                                          ),
                                        ),
                                        child: Icon(Icons.arrow_downward),
                                      ),
                                    ),
                                  SizedBox(width: 15),

                                  _controller.myCardList[index]['Stock'] != 0
                                      ? Text(
                                          _controller
                                              .myCardList[index]['Quantity']
                                              .toString(),
                                        )
                                      : Text(
                                          'Out Of Stock',
                                          style: TextStyle(color: Colors.red),
                                        ),

                                  SizedBox(width: 15),

                                  if (_controller.myCardList[index]['Stock'] != 0)
                                    GestureDetector(
                                      onTap: () {
                                        _controller.Increment(index);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: Color(0xff8F959E),
                                          ),
                                        ),
                                        child: Icon(Icons.arrow_upward),
                                      ),
                                    ),
                                  Spacer(),
                                  GestureDetector(
                                    onTap: () {
                                      _controller.deleteItem(index);
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Color(0xff8F959E),
                                        ),
                                      ),
                                      child: Icon(Icons.delete_outline),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  itemCount: _controller.myCardList.value.length,
                ),
              ),
            ),
            SizedBox(height: 20),

            Row(
              children: [
                Text(
                  'Delivery Address',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                ),
                Spacer(),
                IconButton(
                  onPressed: () {
                    Get.toNamed(RouteName.address_page);
                  },
                  icon: Icon(Icons.keyboard_arrow_right_outlined),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image.asset('assets/images/Rectangle 584.png'),
                Icon(Icons.map),
                SizedBox(width: 15),
                Expanded(
                  child: ListTile(
                    //leading: Image.asset('assets/Rectangle 584.png'),
                    title: Text(
                      'Chhatak, Sunamgonj 12/8AB',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Text(
                      'Sylhet',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Obx(
                  () => Checkbox(
                    value: _controller.isCheckedAddress.value,
                    onChanged: (value) {
                      _controller.isCheckedAddress.value = value ?? false;
                    },
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  'Payment Method',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                ),
                Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.keyboard_arrow_right_outlined),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image.asset('assets/images/Rectangle 584.png'),
                Icon(Icons.payment),
                SizedBox(width: 15),
                Expanded(
                  child: ListTile(
                    //leading: Image.asset('assets/Rectangle 584.png'),
                    title: Text(
                      'Visa Classic',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Text(
                      '***8454',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Obx(
                  () => Checkbox(
                    value: _controller.isCheckedVisa.value,
                    onChanged: (value) {
                      _controller.isCheckedVisa.value = value ?? false;
                    },
                  ),
                ),
              ],
            ),
           Row(
             crossAxisAlignment: CrossAxisAlignment.start,
             children:[ Text(
                  'Oder Info',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                ),]
           ),

            Row(children: [Text('Subtotal', style: TextStyle(fontWeight: FontWeight.w400, fontSize: 15, color: Colors.grey),), Spacer(), Text('\$110')]),
            Row(children: [Text('Shipping Cast',style: TextStyle(fontWeight: FontWeight.w400, fontSize: 15, color: Colors.grey),), Spacer(), Text('\$10')]),
            Row(children: [Text('Total',style: TextStyle(fontWeight: FontWeight.w400, fontSize: 15, color: Colors.grey),), Spacer(), Text('\$120')]),
            SizedBox(height: 24,),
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
                  'Checkout',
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
