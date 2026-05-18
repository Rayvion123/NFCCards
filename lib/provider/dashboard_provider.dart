import 'package:digital_business_card/provider/base_provider.dart';
import 'package:digital_business_card/view/create_view.dart';
import 'package:digital_business_card/view/profile_view.dart';
import 'package:flutter/cupertino.dart';
import '../view/home_view.dart';

class DashboardProvider extends BaseProvider {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  set selectedIndex(int value) {
    _selectedIndex = value;
    customNotify();
  }

  final List<Widget> pages = [
    const HomeView(),
    /*const SizedBox(),*/
    const CreateView(),
    const ProfileView(),
  ];
}
