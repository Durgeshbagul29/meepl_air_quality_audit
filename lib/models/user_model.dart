class UserModel {
  final String name;
  final String role;
  final String email;
  final String employeeId;
  const UserModel({required this.name, required this.role, required this.email, required this.employeeId});

  Map<String, dynamic> toMap() => {'name': name, 'role': role, 'email': email, 'employeeId': employeeId};

  factory UserModel.fromMap(Map<String, dynamic> m) => UserModel(
        name: (m['name'] ?? '') as String,
        role: (m['role'] ?? '') as String,
        email: (m['email'] ?? '') as String,
        employeeId: (m['employeeId'] ?? '') as String,
      );

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    return parts.length == 1 ? parts.first[0] : '${parts.first[0]}${parts.last[0]}';
  }
}
