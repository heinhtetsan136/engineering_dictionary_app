import 'package:engineering_dictionary/dbService/databaseModel/databaseModel.dart';
import 'package:engineering_dictionary/provider/favourite_provider.dart';
import 'package:engineering_dictionary/ui/widget/dictionary_detail_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class DictionaryListWidget extends StatelessWidget {
  final bool isFav;
  const DictionaryListWidget({
    super.key,
    required this.models,
   this.isFav=false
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
          onTap: ()async{
          await  Navigator.push(context, CupertinoPageRoute(builder: (_){
              return DictionaryDetailWidget(databasemodel: model,);
            }));
          if(isFav){
            Provider.of<FavouriteProvider>(context,listen: false).get();
          }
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