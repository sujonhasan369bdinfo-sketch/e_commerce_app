import 'package:demo_apps/pages/main_page/main_page.dart';
import 'package:demo_apps/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../custom_base/custom_title.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List brands = [
    {'name': 'Adidas', 'icon': 'assets/Adidas.svg'},
    {'name': 'Nike', 'icon': 'assets/nike.svg'},
    {'name': 'Fila', 'icon': 'assets/fila.svg'},
    {'name': 'Adidas', 'icon': 'assets/Adidas.svg'},
    {'name': 'Nike', 'icon': 'assets/nike.svg'},
    {'name': 'Fila', 'icon': 'assets/fila.svg'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Hello',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Welcome to laza.',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(
                            fillColor: Color(0xffF5F6FA),
                            filled: true,
                            hintText: 'search',
                            contentPadding: EdgeInsets.all(15),
                            prefixIconConstraints: BoxConstraints(
                              maxWidth: 40,
                              maxHeight: 40,
                            ),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(
                                left: 10.0,
                                right: 10.0,
                              ),
                              child: SvgPicture.asset('assets/Search.svg'),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.deepPurpleAccent,
                        ),
                        child: SvgPicture.asset(
                          'assets/Voice.svg',
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  CustomTitle(
                    title: 'Choose Brand',
                    subtitle: 'View All',
                    onTap: () {},
                  ),

                  _custom_brand_box(),

                  CustomTitle(
                    title: 'New Arraival',
                    subtitle: 'View All',
                    onTap: () {},
                  ),
                  SizedBox(height: 20),
                  MasonryGridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    itemCount: 10,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image(
                                  height: 300,
                                  width: double.infinity,
                                  image: AssetImage(
                                    'assets/images/img_product1.png',
                                  ),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Positioned(
                                top: 10,
                                right: 10,
                                child: SvgPicture.asset('assets/wishlist.svg'),
                              ),
                            ],
                          ),
                          Text(
                            'Product name',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 11,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            '\$32',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _custom_brand_box() {
    return SizedBox(
      height: 50,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 10),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          var  brand = brands[index];
          var  isBrand = brand['name'] == 'Nike' || brand['name'] == 'Adidas' || brand['name'] == 'Fila' ; //check if it's Nike

          //if Nike → make button, else normal container
          Widget brandContainer = Container(
            height: 50,
            width: 115,
            padding: EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color(0xffF5F6FA),
            ),
            child: Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xffFEFEFE),
                  ),
                  child: SvgPicture.asset(brand['icon'], fit: BoxFit.scaleDown),
                ),
                SizedBox(width: 10),
                Text(
                  brand['name'],
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          );

          return isBrand
              ? InkWell(
            onTap: () {
              if (brand['name'] == 'Nike') {
                Get.toNamed(RouteName.nike_page);
              } else if (brand['name'] == 'Adidas') {
                Get.toNamed(RouteName.adidas_page);
              } else if (brand['name'] == 'Fila') {
                Get.toNamed(RouteName.fila_page);
              }
            },
            child: brandContainer,
          ): brandContainer;

        },
        separatorBuilder: (context, index) {
          return SizedBox(width: 10);
        },
        itemCount: brands.length,
      ),
    );
  }

  _appBar() {
    return AppBar(
      leading: InkWell(
        onTap: () {
          keyscaffold.currentState!.openDrawer();
        },
        child: Padding(
          padding: EdgeInsets.only(left: 20),
          child: CircleAvatar(
            radius: 40,
            backgroundColor: Color(0xffF5F6FA),
            child: SvgPicture.asset('assets/menu.svg'),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 20),
          child: CircleAvatar(
            backgroundColor: Color(0xffF5F6FA),
            child: IconButton(
              onPressed: () {},
              icon: SvgPicture.asset('assets/Bag.svg'),
            ),
          ),
        ),
      ],
    );
  }
}
