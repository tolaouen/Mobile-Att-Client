class LeaveTypeModel {
  const LeaveTypeModel({
    required this.id,
    required this.name,
    required this.description,
    required this.iconName,
    required this.isActive,
  });

  final int id;
  final String name;
  final String description;
  final String iconName;
  final bool isActive;

  LeaveTypeModel copyWith({
    int? id,
    String? name,
    String? description,
    String? iconName,
    bool? isActive,
  }) {
    return LeaveTypeModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'description': description,
    'iconName': iconName,
    'isActive': isActive,
  };

  factory LeaveTypeModel.fromMap(Map<String, dynamic> map) {
    return LeaveTypeModel(
      id: map['id'] as int? ?? 0,
      name: map['name'] as String? ?? '',
      description: map['description'] as String? ?? '',
      iconName: map['iconName'] as String? ?? '',
      isActive: map['isActive'] as bool? ?? false,
    );
  }
}
