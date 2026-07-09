import 'package:engineering_dictionary/dbService/databaseModel/databaseModel.dart';
import 'package:engineering_dictionary/dbService/db_service.dart';
import 'package:flutter/cupertino.dart';

class EngineeringProvider extends ChangeNotifier{
  List<DatabaseModel> models=[];
  final DbService dbService=DbService();
  void search(String keyWord)async{
    final result=await dbService.search(keyWord);
    models=result;
    notifyListeners();

  }
  void clearAllFavourite()async{
    await dbService.clearFav();
  }
}