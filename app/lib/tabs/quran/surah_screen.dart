import 'package:app/app_theme.dart';
import 'package:app/tabs/quran/quran_tab.dart';
import 'package:app/tabs/settings/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class SurahScreen extends StatefulWidget {
  static const String routename = "/suraScreen";

  @override
  State<SurahScreen> createState() => _SurahScreenState();
}

class _SurahScreenState extends State<SurahScreen> {
  List<String> ayat = [];

  late SurahScreenArgs args;

  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    args = ModalRoute.of(context)!.settings.arguments as SurahScreenArgs;
    if (ayat.isEmpty) {
      loadSurahFile();
    }
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(settingsProvider.backgroundImage),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            args.surah_name,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        body: Container(
          margin: EdgeInsets.symmetric(
            vertical: MediaQuery.of(context).size.height * 0.06,
            horizontal: MediaQuery.of(context).size.width * 0.07,
          ),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(20),
          ),
          child: ayat.isEmpty
              ? Center(
                  child: CircularProgressIndicator(
                    color: AppTheme.primaryLight,
                  ),
                )
              : ListView.separated(
                  itemBuilder: (context, index) => Text(
                    "${index + 1}${ayat[index]}",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  itemCount: ayat.length,
                  separatorBuilder: (index, context) => SizedBox(height: 12),
                ),
        ),
      ),
    );
  }

  Future<void> loadSurahFile() async {
    String surah = await rootBundle.loadString(
      "assets/files/${args.index + 1}.txt",
    );
    ayat = surah.split("\n");
    setState(() {});
  }
}
