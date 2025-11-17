
import 'package:demo_apps/pages/auth/password.dart';
import 'package:demo_apps/pages/brands_page/adidas_page.dart';
import 'package:demo_apps/pages/brands_page/fila_page.dart';
import 'package:demo_apps/pages/brands_page/nikepage.dart';
import 'package:demo_apps/pages/home/address/address_page.dart';
import 'package:demo_apps/pages/home/drawer/account_page.dart';
import 'package:demo_apps/pages/home/home_page.dart';
import 'package:demo_apps/pages/main_page/main_page.dart';
import 'package:demo_apps/pages/splash/splash_screen.dart';
import 'package:demo_apps/pages/auth/verification_page.dart';
import 'package:get/get.dart';

import '../pages/auth/forgot_page.dart';
import '../pages/auth/login.dart';
import '../pages/auth/sign_up.dart';

class RouteName {
  static String splash_screen = '/';
  static String login_page = '/login';
  static String signUp = '/sign_up';
  static String forgot_page = '/forgot_password';
  static String image_page = '/images';
  static String verification= '/verificationpage';
  static String password= '/new_password';
  static String mainpage = '/mainpage';
  static String homepage = '/homepage';
  static String nike_page = '/nikePage';
  static String adidas_page = '/adidasPage';
  static String fila_page = '/filaPage';
  static String account_info = '/accinfo';
  static String address_page = '/addres';


  static List<GetPage> routes = [
    GetPage(name: RouteName.splash_screen, page: () => SplashScreen()),
    GetPage(name: RouteName.login_page, page: () => LoginPage()),
    GetPage(name: RouteName.signUp, page: () => SignUp()),
    GetPage(name: RouteName.forgot_page, page: () => ForgatePage()),
    GetPage(name: RouteName.verification, page: () => VerificationPage()),
    GetPage(name: RouteName.password, page: ()=> Password()),
    GetPage(name: RouteName.mainpage, page: ()=> MainPage()),
    GetPage(name: RouteName.homepage, page: ()=> HomePage()),
    GetPage(name: RouteName.nike_page, page: ()=> Nikepage()),
    GetPage(name: RouteName.adidas_page, page: ()=> AdidasPage()),
    GetPage(name: RouteName.fila_page, page: ()=> FilaPage()),
    GetPage(name: RouteName.account_info, page: ()=> AccountPage()),
    GetPage(name: RouteName.address_page, page: ()=> AddressPage()),

  ];
}

