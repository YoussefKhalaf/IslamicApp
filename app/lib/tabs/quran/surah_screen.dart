import 'package:app/tabs/quran/quran_tab.dart';
import 'package:flutter/material.dart';

class SurahScreen extends StatelessWidget {
  static const String routename = "/suraScreen";

  @override
  Widget build(BuildContext context) {
    SurahScreenArgs args =
        ModalRoute.of(context)!.settings.arguments as SurahScreenArgs;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/default_bg.png"),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            args.surah_name,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
        ),
        body: Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.symmetric(horizontal: 29, vertical: 29),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(50),
          ),
        ),
      ),
    );
  }
}
