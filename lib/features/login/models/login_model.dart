class UserData {
  UserData({
    required this.code,
    required this.message,
    required this.model,
  });
  late final int code;
  late final String message;
  late final UserModel model;

  UserData.fromJson(Map<String, dynamic> json){
    code = json['code'];
    message = json['message'];
    model = UserModel.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    _data['message'] = message;
    _data['data'] = model.toJson();
    return _data;
  }
}

class UserModel {
  UserModel({
    required this.token,
    required this.name,
    required this.email,
    required this.image,
  });
  late final String token;
  late final String name;
  late final String email;
  late final String image;

  UserModel.fromJson(Map<String, dynamic> json){
    token = json['token'];
    name = json['name'];
    email = json['email'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['token'] = token;
    _data['name'] = name;
    _data['email'] = email;
    _data['image'] = image;
    return _data;
  }
}