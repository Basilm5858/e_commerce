class AuthModel {
  final bool status;
  final String message;
  final Map? data;

  new({required this.status, required this.message, this.data});
  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      status: json["status"],
      message: json["message"],
      data: json["data"],
    );
  }
}
