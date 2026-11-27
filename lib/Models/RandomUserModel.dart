class Randomusermodel {
  final String gender;
  final String email;
  final String phone;

  //name
  final String title;
  final String first;
  final String last;

  //location
  final String country;
  final String state;
  final String city;

  //picture
  final String medium;

  Randomusermodel({
    required this.gender,
    required this.email,
    required this.phone,
    required this.title,
    required this.first,
    required this.last,
    required this.country,
    required this.state,
    required this.city,
    required this.medium,
  });

  factory Randomusermodel.fromJson(Map<String, dynamic> json) {
    return Randomusermodel(
      gender: json["gender"],
      email: json["email"],
      phone: json["phone"],
      title: json["name"]["title"],
      first: json["name"]["first"],
      last: json["name"]["last"],
      country: json["location"]["country"],
      state: json["location"]["state"],
      city: json["location"]["city"],
      medium: json["picture"]["medium"],
    );
  }
}
