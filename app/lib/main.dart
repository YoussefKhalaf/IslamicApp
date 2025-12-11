import 'package:app/app_theme.dart';
import 'package:app/home_screen.dart';
import 'package:app/tabs/hadeth/hadeth_details_screen.dart';
import 'package:app/tabs/quran/surah_screen.dart';
import 'package:app/tabs/settings/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => SettingsProvider(),
      child: IslamicApp(),
    ),
  );
}

class IslamicApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routname: (context) => HomeScreen(),
        SurahScreen.routename: (context) => SurahScreen(),
        HadethDetailsScreen.routename: (context) => HadethDetailsScreen(),
      },
      initialRoute: HomeScreen.routname,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settingsProvider.themeMode,
    );
  }
}
