import 'package:engineering_dictionary/ui/page/dictionary_page.dart';
import 'package:flutter/cupertino.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(items: [
        BottomNavigationBarItem(icon: Icon(CupertinoIcons.book)),
        BottomNavigationBarItem(icon: Icon(CupertinoIcons.book_fill)),
        BottomNavigationBarItem(icon: Icon(CupertinoIcons.settings_solid)),
      ]),
      tabBuilder: (_,i){
        if(i==0){ return DictionaryPage();}
        return Placeholder();

      },
    );
  }
}
