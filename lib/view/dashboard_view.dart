import 'package:digital_business_card/view/base_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../constants/color_constants.dart';
import '../constants/string_constants.dart';
import '../provider/dashboard_provider.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<DashboardProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          body: provider.pages[provider.selectedIndex],
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Colors.grey.shade200, width: 1),
              ),
            ),
            child: BottomNavigationBar(
              currentIndex: provider.selectedIndex,
              onTap: (index) {
                provider.selectedIndex = index;
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: ColorConstants.primaryColor,
              unselectedItemColor: ColorConstants.color6A7282,
              selectedLabelStyle: TextStyle(
                fontFamily: StringConstants.fontFamilyArimo,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              unselectedLabelStyle: TextStyle(
                fontSize: 12,
                fontFamily: StringConstants.fontFamilyArimo,
                fontWeight: FontWeight.w400,
              ),
              showUnselectedLabels: true,
              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.home_outlined),
                  activeIcon: const Icon(Icons.home),
                  label: 'home'.tr(),
                ),
                /*BottomNavigationBarItem(
                  icon: const Icon(Icons.credit_card_outlined),
                  activeIcon: const Icon(Icons.credit_card),
                  label: 'cards'.tr(),
                ),*/
                BottomNavigationBarItem(
                  icon: const Icon(Icons.add_circle_outline),
                  activeIcon: const Icon(Icons.add_circle),
                  label: 'create'.tr(),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.person_outline),
                  activeIcon: const Icon(Icons.person),
                  label: 'profile'.tr(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
