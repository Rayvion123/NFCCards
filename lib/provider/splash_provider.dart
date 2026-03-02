import 'package:digital_business_card/provider/base_provider.dart';
import 'package:digital_business_card/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../helpers/shared_pref.dart';

class SplashProvider extends BaseProvider {
  Future<void> navigate(BuildContext context) async {
    bool isLoggedIn = SharedPref.prefs?.getBool(SharedPref.isLoggedIn) ?? false;

    debugPrint('isLoggedIn: $isLoggedIn');

    if (isLoggedIn) {
      context.go(AppPaths.dashboard);
    } else {
      context.go(AppPaths.login);
    }
  }
}
