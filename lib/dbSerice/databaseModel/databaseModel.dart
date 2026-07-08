class Databasemodel {
  final int id;
  final String eng, myan, type;
  final int? fav;

  Databasemodel({
    required this.id,
    required this.eng,
    required this.myan,
    required this.type,
    required this.fav,
  });
  factory Databasemodel.fromJson(
    Map<String, dynamic> json,
  ) {
    return Databasemodel(
      id: json["id"],
      eng: json["eng"],
      myan: json["myan"],
      type: json["type"],
      fav: json["favourite"],
    );
  }
}
