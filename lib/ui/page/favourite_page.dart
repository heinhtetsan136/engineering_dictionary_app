import 'package:engineering_dictionary/provider/favourite_provider.dart';
import 'package:engineering_dictionary/ui/widget/dictionaryListWidget.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
class FavouritePage extends StatefulWidget {
  const FavouritePage({super.key});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

class _FavouritePageState extends State<FavouritePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((d){
      Provider.of<FavouriteProvider>(context,listen: false).get();
    });
  }
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text("Favourites"),
          
        ),
        child:SafeArea(
          child: Consumer<FavouriteProvider>(builder: (_,p,__){
                return DictionaryListWidget(models: p.models,isFav: true,);
              }),
        ) );
  }
}
