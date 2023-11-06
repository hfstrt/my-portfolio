// ignore_for_file: public_member_api_docs, sort_constructors_first

class EdecuationModel {
  final String educationName;
  final String instutedName;
  final String educationDiscrption;
  EdecuationModel({
    required this.educationName,
    required this.instutedName,
    required this.educationDiscrption,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'educationName': educationName,
      'instutedName': instutedName,
      'educationDiscrption': educationDiscrption,
    };
  }

  factory EdecuationModel.fromMap(Map<String, dynamic> map) {
    return EdecuationModel(
      educationName: map['educationName'] as String,
      instutedName: map['instutedName'] as String,
      educationDiscrption: map['educationDiscrption'] as String,
    );
  }
}
