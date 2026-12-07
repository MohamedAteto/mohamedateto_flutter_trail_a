class ProfileModel {
  final String name;
  final String email;
  final String phone;

  ProfileModel({required this.name, required this.email, required this.phone});

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      name: json["data"]["user"]["name"],
      email: json["data"]["user"]["email"],
      phone: json["data"]["user"]["phone"],
    );
  }
}
