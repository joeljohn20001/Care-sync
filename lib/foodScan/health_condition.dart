class HealthCondition {
  final String name;
  bool isSelected;

  HealthCondition({required this.name, this.isSelected = false});

  HealthCondition copyWith({
    String? name,
    bool? isSelected,
  }) {
    return HealthCondition(
      name: name ?? this.name,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  factory HealthCondition.fromMap(Map<String, dynamic> map) {
    return HealthCondition(
      name: map['name'],
      isSelected: map['isSelected'] ?? false,
    );
  }
}
