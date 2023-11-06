class SkillModel {
  final String fieldName;
  final String fieldDiscrption;
  final String icon;

  SkillModel({
    required this.fieldName,
    required this.fieldDiscrption,
    required this.icon,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldName': fieldName,
      'fieldDiscrption': fieldDiscrption,
      'icon': icon,
    };
  }

  factory SkillModel.fromMap(Map<String, dynamic> map) {
    return SkillModel(
      fieldName: map['fieldName'] as String,
      fieldDiscrption: map['fieldDiscrption'] as String,
      icon: map['icon'] as String,
    );
  }
}
