class OfficeLocationModel {
  const OfficeLocationModel({
    required this.id,
    required this.officeName,
    required this.latitude,
    required this.longitude,
    required this.allowedRadiusInMeters,
    required this.isActive,
  });

  final int id;
  final String officeName;
  final double latitude;
  final double longitude;
  final double allowedRadiusInMeters;
  final bool isActive;

  OfficeLocationModel copyWith({
    int? id,
    String? officeName,
    double? latitude,
    double? longitude,
    double? allowedRadiusInMeters,
    bool? isActive,
  }) {
    return OfficeLocationModel(
      id: id ?? this.id,
      officeName: officeName ?? this.officeName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      allowedRadiusInMeters:
          allowedRadiusInMeters ?? this.allowedRadiusInMeters,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'officeName': officeName,
    'latitude': latitude,
    'longitude': longitude,
    'allowedRadiusInMeters': allowedRadiusInMeters,
    'isActive': isActive,
  };

  factory OfficeLocationModel.fromMap(Map<String, dynamic> map) {
    return OfficeLocationModel(
      id: map['id'] as int? ?? 0,
      officeName: map['officeName'] as String? ?? '',
      latitude: (map['latitude'] as num?)?.toDouble() ?? 0,
      longitude: (map['longitude'] as num?)?.toDouble() ?? 0,
      allowedRadiusInMeters:
          (map['allowedRadiusInMeters'] as num?)?.toDouble() ?? 0,
      isActive: map['isActive'] as bool? ?? false,
    );
  }
}
