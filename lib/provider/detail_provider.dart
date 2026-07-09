import 'package:engineering_dictionary/dbService/db_service.dart';
import 'package:flutter/cupertino.dart';

class DetailProvider extends ChangeNotifier{
  int? favourite;
  final DbService dbService=DbService();
  void getFav(int id)async{
    final result=await dbService.getFav(id);
    favourite=result;
    notifyListeners();
  }
  void updateFav(int id,int fav)async{
    await dbService.updateFav(id, fav);
    getFav(id);
    notifyListeners();
  }
}