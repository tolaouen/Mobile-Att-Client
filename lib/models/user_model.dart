class UserModel {
  const UserModel({
    required this.id,
    required this.employeeCode,
    required this.name,
    required this.email,
    required this.phone,
    required this.profilePhoto,
    required this.department,
    required this.position,
    required this.status,
  });

  final int id;
  final String employeeCode;
  final String name;
  final String email;
  final String phone;
  final String profilePhoto;
  final String department;
  final String position;
  final String status;

  UserModel copyWith({
    int? id,
    String? employeeCode,
    String? name,
    String? email,
    String? phone,
    String? profilePhoto,
    String? department,
    String? position,
    String? status,
  }) {
    return UserModel(
      id: id ?? this.id,
      employeeCode: employeeCode ?? this.employeeCode,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      department: department ?? this.department,
      position: position ?? this.position,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'employeeCode': employeeCode,
    'name': name,
    'email': email,
    'phone': phone,
    'profilePhoto': profilePhoto,
    'department': department,
    'position': position,
    'status': status,
  };

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as int? ?? 0,
      employeeCode: map['employeeCode'] as String? ?? '',
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      profilePhoto: map['profilePhoto'] as String? ?? '',
      department: map['department'] as String? ?? '',
      position: map['position'] as String? ?? '',
      status: map['status'] as String? ?? '',
    );
  }
}
