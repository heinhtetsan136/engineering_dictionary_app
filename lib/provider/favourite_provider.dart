import 'package:engineering_dictionary/dbService/databaseModel/databaseModel.dart';
import 'package:engineering_dictionary/dbService/db_service.dart';
import 'package:flutter/cupertino.dart';

class FavouriteProvider extends ChangeNotifier{
  List<DatabaseModel> models=[];
  final DbService dbService=DbService();
  void get()async{
    final result=await dbService.getAllFav();
    models=result;
    notifyListeners();

  }

}