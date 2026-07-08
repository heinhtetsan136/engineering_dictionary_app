import 'package:engineering_dictionary/dbService/databaseModel/databaseModel.dart';
import 'package:flutter/cupertino.dart';

class DictionaryDetailWidget
    extends StatefulWidget {
  final Databasemodel databasemodel;
  DictionaryDetailWidget({
    super.key,
    required this.databasemodel,
  });

  @override
  State<DictionaryDetailWidget> createState() =>
      _DictionaryDetailWidgetState();
}

class _DictionaryDetailWidgetState
    extends State<DictionaryDetailWidget> {
  @override
  Widget build(BuildContext context) {
    final model = widget.databasemodel;
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(model.eng),
        trailing: Icon(CupertinoIcons.heart),
      ),
      child: ListView(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.fromLTRB(
              8,
              0,
              8,
              8,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                14,
              ),
              color: CupertinoColors
                  .systemBackground
                  .resolveFrom(context),
              border: Border.all(
                color: CupertinoColors.systemGrey5
                    .resolveFrom(context),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "English Definition",
                  style: TextStyle(fontSize: 11),
                ),
                SizedBox(height: 8,),
                Text(
                  model.eng,
                  style: TextStyle(
                    fontSize: 15,
                    color: CupertinoColors.label
                        .resolveFrom(context),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(8),
            color: CupertinoColors.systemBackground.resolveFrom(context),
              child: Text(model.type)),
          Container(
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.fromLTRB(
              8,
              0,
              8,
              8,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                14,
              ),
              color: CupertinoColors
                  .systemBackground
                  .resolveFrom(context),
              border: Border.all(
                color: CupertinoColors.systemGrey5
                    .resolveFrom(context),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Myanmar မြန်မာဘာသာ",
                  style: TextStyle(fontSize: 11),
                ),
                SizedBox(height: 8,),
                Text(
                  model.myan.split("~~~")[0],
                  style: TextStyle(
                    fontSize: 15,
                    color: CupertinoColors.label
                        .resolveFrom(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
