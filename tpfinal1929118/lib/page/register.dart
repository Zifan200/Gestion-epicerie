class Register {
  String? name;
  String? email;
  String? password;
  String? confirmPassword;

  Register({this.name, this.email, this.password, this.confirmPassword});

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
    };
  }
}
