import 'package:engineering_dictionary/dbSerice/databaseModel/databaseModel.dart';
import 'package:engineering_dictionary/dbSerice/db_service.dart';
import 'package:flutter/cupertino.dart';

class EngineeringProvider extends ChangeNotifier{
  List<Databasemodel> models=[];
  final DbService dbService=DbService();
  void search(String keyWord)async{
    final result=await dbService.search(keyWord);
    models=result;
    notifyListeners();

  }
}