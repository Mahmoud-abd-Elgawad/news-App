import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test2/core/app_assets.dart';
import 'package:test2/presentaion/home/home_screen.dart';
import '../../core/provider/theme_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String routeName = "/splashScreen";
  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDark;
    final backgroundColor = isDark ? Colors.black : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Image.asset(
              isDark ? AppAsset.spalshImageDark : AppAsset.spalshImageLight,
              width: 250,
              height: 250,
            ),
            const Spacer(),
            Image.asset(
              isDark ? AppAsset.routeLogoDark: AppAsset.routeLogoLight,
              width: 150,
              height: 150,
            ),
          ],
        ),
      ),
    );
  }
}
