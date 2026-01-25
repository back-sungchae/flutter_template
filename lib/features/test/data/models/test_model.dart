class TestModel {
  final String email;
  final String token;

  TestModel({required this.email, required this.token});

  factory TestModel.fromJson(Map<String, dynamic> json) {
    return TestModel(email: json['email'], token: json['token']);
  }
}
