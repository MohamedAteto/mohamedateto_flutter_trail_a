class RegisterModel {
  final bool status;
  final String message;
  final Map? data;

  RegisterModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      status: json["status"] ?? false,
      message: json["message"] ?? '',
      data: json["data"],
    );
  }
}
