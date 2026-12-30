class Shelf {
  String? id;
  String? shelfName;

  Shelf({
    required this.id,
    this.shelfName,
  });

  factory Shelf.fromJson(Map<String, dynamic> json) {
    return Shelf(
      id: json['id'],
      shelfName: json['shelf_name'],
    );
  }
}