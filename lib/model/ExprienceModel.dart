// ignore_for_file: public_member_api_docs, sort_constructors_first

class ExperienceModel {
  final String fieldName;
  final String fieldDiscrption;
  final String fieldExperience;
  ExperienceModel({
    required this.fieldName,
    required this.fieldDiscrption,
    required this.fieldExperience,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldName': fieldName,
      'fieldDiscrption': fieldDiscrption,
      'fieldExperience': fieldExperience,
    };
  }

  factory ExperienceModel.fromMap(Map<String, dynamic> map) {
    return ExperienceModel(
      fieldName: map['fieldName'] as String,
      fieldDiscrption: map['fieldDiscrption'] as String,
      fieldExperience: map['fieldExperience'] as String,
    );
  }
}
