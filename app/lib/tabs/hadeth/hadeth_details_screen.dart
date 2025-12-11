import 'package:app/app_theme.dart';
import 'package:app/tabs/hadeth/hadeth.dart';
import 'package:app/tabs/settings/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HadethDetailsScreen extends StatelessWidget {
  static const String routename = "/hadeth-details";

  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    Hadeth args = ModalRoute.of(context)!.settings.arguments as Hadeth;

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
            args.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        body: Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.symmetric(
            vertical: MediaQuery.of(context).size.height * 0.07,
            horizontal: MediaQuery.of(context).size.width * 0.07,
          ),
          decoration: BoxDecoration(
            color: settingsProvider.isDark ? AppTheme.black : AppTheme.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(20),
          ),
          child: args.content.isEmpty
              ? CircularProgressIndicator(color: AppTheme.primaryLight)
              : ListView.separated(
                  itemBuilder: (context, index) => Text(
                    args.content[index],
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 12),
                  itemCount: args.content.length,
                ),
        ),
      ),
    );
  }
}
