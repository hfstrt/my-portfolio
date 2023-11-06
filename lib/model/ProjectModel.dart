// ignore_for_file: public_member_api_docs, sort_constructors_first
class ProjectModel {
  final String projectName;
  final String projectImage;
  final String projectDiscription;
  final String projectGitUrl;
  final String? projectVideoUrl;

  ProjectModel({
    required this.projectName,
    required this.projectImage,
    required this.projectDiscription,
    required this.projectGitUrl,
    this.projectVideoUrl,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectName': projectName,
      'projectImage': projectImage,
      'projectDiscription': projectDiscription,
      'projectGitUrl': projectGitUrl,
      'projectVideoUrl': projectVideoUrl,
    };
  }

  factory ProjectModel.fromMap(Map<String, dynamic> map) {
    return ProjectModel(
      projectName: map['projectName'] as String,
      projectImage: map['projectImage'] as String,
      projectDiscription: map['projectDiscription'] as String,
      projectGitUrl: map['projectGitUrl'] as String,
      projectVideoUrl: map['projectVideoUrl'] != null
          ? map['projectVideoUrl'] as String
          : null,
    );
  }
}
