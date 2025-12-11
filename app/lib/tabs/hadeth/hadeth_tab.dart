import 'package:app/tabs/hadeth/hadeth.dart';
import 'package:app/tabs/hadeth/hadeth_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HadethTab extends StatefulWidget {
  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<Hadeth> ahadeth = [];
  @override
  Widget build(BuildContext context) {
    loadAhadethFile();
    return Container(
      child: Column(
        children: [
          Image.asset("assets/images/hadeth_logo.png"),
          SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => GestureDetector(
                onTap: () => Navigator.of(context).pushNamed(
                  HadethDetailsScreen.routename,
                  arguments: ahadeth[index],
                ),
                child: Text(
                  ahadeth[index].title,
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              separatorBuilder: (context, index) => SizedBox(height: 12),
              itemCount: ahadeth.length,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> loadAhadethFile() async {
    String ahadethFileContent = await rootBundle.loadString(
      "assets/files/ahadeth.txt",
    );
    List<String> ahadethText = ahadethFileContent.split("#");
    ahadeth = ahadethText.map((hadethText) {
      List<String> hadethLines = hadethText.trim().split("\n");
      String title = hadethLines.first;
      hadethLines.removeAt(0);
      List<String> content = hadethLines;
      return Hadeth(title: title, content: content);
    }).toList();
    setState(() {});
  }
}
