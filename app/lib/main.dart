import 'package:app/app_theme.dart';
import 'package:app/home_screen.dart';
import 'package:app/tabs/hadeth/hadeth_details_screen.dart';
import 'package:app/tabs/quran/surah_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(IslamicApp());
}

class IslamicApp extends StatelessWidget {
  @override
  Widget build(BuildContext build) {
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
      themeMode: ThemeMode.light,
    );
  }
}
