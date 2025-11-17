import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardController extends GetxController {
  RxBool isCheckedAddress = false.obs;
 RxBool isCheckedVisa = false.obs;


  RxList<Map<String, dynamic>> myCardList = <Map<String, dynamic>>[
    {
      'Stock': 10,
      'ProductName': 'Mens Tie-Dye T-Shirt Nike Sportswear 1',
      'ProductPrice': '34.00',
      'ProductImage': 'assets/images/IMG.png',
      'Tax': '5',
      'Quantity': 0,
    },
    {
      'Stock': 45,
      'ProductName': 'Mens Tie-Dye T-Shirt Nike Sportswear 2',
      'ProductPrice': '32.00',
      'ProductImage': 'assets/images/IMG1.png',
      'Tax': '5',
      'Quantity': 1,
    },
    {
      'Stock': 4,
      'ProductName': 'Mens Tie-Dye T-Shirt Nike Sportswear 3',
      'ProductPrice': '33.00',
      'ProductImage': 'assets/images/IMG.png',
      'Tax': '5',
      'Quantity': 2,
    },
    {
      'Stock': 0,
      'ProductName': 'Mens Tie-Dye T-Shirt Nike Sportswear 2',
      'ProductPrice': '32.00',
      'ProductImage': 'assets/images/IMG1.png',
      'Tax': '5',
      'Quantity': 1,
    },
  ].obs;

  Increment(int index) {
    if (myCardList[index]['Quantity'] < myCardList[index]['Stock']) {
      myCardList[index]['Quantity']++;
      myCardList.refresh();
    }
  }

  Decrement(int index) {
    if (myCardList[index]['Quantity'] >= 1) {
      myCardList[index]['Quantity']--;
      myCardList.refresh();
    }
  }

  deleteItem(int index) {
    Get.defaultDialog(
      title: 'Delete',
      middleText: 'Are you sure ? you want to delete this item',
      actions: [
        TextButton(
          onPressed: () {
            myCardList.removeAt(index);
            Get.back();
          },
          child: Text('Yes'),
        ),
        TextButton(
          onPressed: () {
            Get.back();
          },
          child: Text('No'),
        ),
      ],
    );
  }
}

