import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:test2/presentaion/Search_Screen/search_screen.dart';
import 'package:test2/presentaion/Search_Screen/search_view.dart';
import 'package:test2/presentaion/Splash_Screen/splashScreen.dart';
import 'package:test2/presentaion/home/home_screen.dart';
import 'core/app_shared_preferences.dart';
import 'core/app_theme.dart';
import 'core/provider/LanguageProvider.dart';
import 'core/provider/theme_provider.dart';
import 'l10n/app_localizations.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppSharedPreferences.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: const NewsApp(),
    ),
  );
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);

    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.getSelectedThemeMode(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: languageProvider.getSelectedLocale(),
      debugShowCheckedModeBanner: false,

      routes: {
        HomeScreen.routeName: (_) => HomeScreen(),
        SearchView.routeName: (_) => SearchView(),
        SplashScreen.routeName: (_) => SplashScreen(),

      },
      initialRoute: SplashScreen.routeName,
    );
  }
}



