import 'package:digital_business_card/view/base_view.dart';
import 'package:flutter/material.dart';
import '../provider/splash_provider.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<SplashProvider>(
      onModelReady: (provider) {
        Future.delayed(Duration(seconds: 1), () {
          provider.navigate(context);
        });
      },
      builder: (context, provider, _) =>
          Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}
