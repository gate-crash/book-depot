class Author {
  String? id;
  String? sortingMethod;
  String? genre;
  int? sequenceOrdinal;
<<<<<<< HEAD
<<<<<<< HEAD
  String? name;
=======
  String? fullName;
>>>>>>> author landing page added
=======
  String? name;
>>>>>>> updating authors fullname to name

  Author({
    required this.id,
    this.sortingMethod,
    this.genre,
<<<<<<< HEAD
<<<<<<< HEAD
    this.name,
=======
    this.fullName,
>>>>>>> author landing page added
=======
    this.name,
>>>>>>> updating authors fullname to name
    this.sequenceOrdinal,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: json['id'],
      sortingMethod: json['sorting_method'],
      sequenceOrdinal: json['sequence_ordinal'],
      name: '${json['name']}',
    );
  }

  String? operator [](String other) {
    return null;
  }
}
