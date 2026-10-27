class Author {
  String? id;
  String? firstName;
  String? lastName;
  String? sortingMethod;
  String? genre;
  int? sequenceOrdinal;
<<<<<<< HEAD
  String? name;
=======
  String? fullName;
>>>>>>> author landing page added

  Author({
    required this.id,
    this.sortingMethod,
    this.firstName,
    this.lastName,
    this.genre,
<<<<<<< HEAD
    this.name,
=======
    this.fullName,
>>>>>>> author landing page added
    this.sequenceOrdinal,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: json['id'],
      sortingMethod: json['sorting_method'],
      sequenceOrdinal: json['sequence_ordinal'],
      firstName: json['first_name'],
      lastName: json['last_name'],
<<<<<<< HEAD
      name: '${json['first_name']}',
=======
      fullName: '${json['first_name']} ${json['last_name']}',
>>>>>>> author landing page added
    );
  }

  String? operator [](String other) {
    return null;
  }
}
