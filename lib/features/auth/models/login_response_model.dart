class LoginResponseModel {
  final String? token;

  LoginResponseModel({required this.token});

  factory LoginResponseModel.fromMap(Map<String, dynamic> data) {
    return LoginResponseModel(token: data["token"]);
  }

  Map<String, dynamic> toMap() {
    return {'token': token};
  }
}
