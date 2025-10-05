class UserModel {
  final String id;
  final String email;
  final String name;
  final String? phoneNumber;
  final String? address;
  final String role;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    this.address,
    required this.role,
    required this.createdAt,
  });

  bool get isSeller => role == 'seller';
  bool get isBuyer => role == 'buyer';

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      id: id,
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      phoneNumber: map['phoneNumber'],
      address: map['address'],
      role: map['role'] ?? 'buyer',
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'phoneNumber': phoneNumber,
      'address': address,
      'role': role,
      'createdAt': createdAt,
    };
  }
}
