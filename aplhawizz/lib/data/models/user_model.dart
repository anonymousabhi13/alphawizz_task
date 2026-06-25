class UserModel {
  final int id;
  final String name;
  final String email;
  final String mobile;
  final String status;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.status,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      mobile: json['mobile'],
      status: json['status'] ?? 'ACTIVE',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'mobile': mobile,
      'status': status,
    };
  }
}
