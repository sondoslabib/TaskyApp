class UserModel {
  static const String collection = 'Users';

  UserModel({this.id, this.name, this.email, this.password});
  UserModel.fromJson(Map<String, dynamic> json)
    : this(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        password: json['password'],
      );

  String? id;
  String? name;
  String? email;
  String? password;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'password': password,
  };
}
