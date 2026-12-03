class Shelf {
  String? id;
  String? caseName;
  String? shelfName;

  Shelf({
    required this.id,
    this.caseName,
    this.shelfName,
  });

  factory Shelf.fromJson(Map<String, dynamic> json) {
    return Shelf(
      id: json['id'],
      caseName: json['case_name'],
      shelfName: json['shelf_name'],
    );
  }
}