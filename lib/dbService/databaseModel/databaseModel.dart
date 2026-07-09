class DatabaseModel {
  final int id;
  final String eng, myan, type;
  final int? fav;

  DatabaseModel({
    required this.id,
    required this.eng,
    required this.myan,
    required this.type,
    required this.fav,
  });
  factory DatabaseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return DatabaseModel(
      id: json["id"],
      eng: json["eng"],
      myan: json["myan"],
      type: json["type"],
      fav: json["favourite"],
    );
  }
}
