class Author {
  String? id;
  String? firstName;
  String? lastName;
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
    this.firstName,
    this.lastName,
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
      firstName: json['first_name'],
      lastName: json['last_name'],
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      name: '${json['first_name']}',
=======
      fullName: '${json['first_name']} ${json['last_name']}',
>>>>>>> author landing page added
=======
      name: '${json['first_name']} ${json['last_name']}',
>>>>>>> updating authors fullname to name
=======
     // name: '${json['first_name']} ${json['last_name']}',
      name: '${json['first_name']}',
>>>>>>> added authors get api calls to books widget and book landing
    );
  }

  String? operator [](String other) {
    return null;
  }
}
