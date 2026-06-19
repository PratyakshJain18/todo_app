import 'package:get/get.dart';

import '../view/home_page.dart';
import '../view/login_page.dart';
import '../view/register_page.dart';
import 'HomeBinding.dart';
import 'LoginBinding.dart';

class AppRoutes {
  static const login = "/login";
  static const home = "/home";
  static const register = "/register";
  static final routes=[
    GetPage(name: login, page:()=> LoginPage() , binding: LoginBinding()),
    GetPage(name: home, page: ()=> HomePage() , binding: HomeBinding() ),
    GetPage(name: register, page: ()=>RegisterPage(),binding: LoginBinding())
  ];
}