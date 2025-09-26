class User {
  final String id;
  final String email;
  final String password; // In real app, hash this
  final String name;
  final String? profileImage; // base64 encoded image

  User({
    required this.id,
    required this.email,
    required this.password,
    required this.name,
    this.profileImage,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'password': password,
      'name': name,
      'profileImage': profileImage,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      password: json['password'],
      name: json['name'],
      profileImage: json['profileImage'],
    );
  }
}
