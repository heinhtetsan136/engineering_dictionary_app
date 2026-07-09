import 'package:engineering_dictionary/dbService/databaseModel/databaseModel.dart';
import 'package:engineering_dictionary/ui/widget/dictionary_detail_widget.dart';
import 'package:flutter/cupertino.dart';


class DictionaryListWidget extends StatelessWidget {
  const DictionaryListWidget({
    super.key,
    required this.models,
  });

  final List<DatabaseModel> models;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding:
      EdgeInsetsGeometry.all(8),
      itemCount: models.length,
      itemBuilder: (_, i) {
        final model = models[i];
        return GestureDetector(
          onTap: (){
            Navigator.push(context, CupertinoPageRoute(builder: (_){
              return DictionaryDetailWidget(databasemodel: model,);
            }));
          },
          child: Container(

            margin: EdgeInsets.fromLTRB(8,0,8,8),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(

                borderRadius: BorderRadius.circular(14),
                color: CupertinoColors.systemBackground.resolveFrom(context),
                border: Border.all(
                  color: CupertinoColors.systemGrey5.resolveFrom(context),
                )
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                Text(
                  model.eng,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
                Text(
                  model.type,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
                Text(
                  model.myan,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight:
                    FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow
                      .ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}