// ignore_for_file: public_member_api_docs, sort_constructors_first
class ForMyClient {
  final String title;
  final String discription;
  final String icon;
  ForMyClient({
    required this.title,
    required this.discription,
    required this.icon,
  });

  ForMyClient copyWith({
    String? title,
    String? discription,
    String? icon,
  }) {
    return ForMyClient(
      title: title ?? this.title,
      discription: discription ?? this.discription,
      icon: icon ?? this.icon,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'discription': discription,
      'icon': icon,
    };
  }

  factory ForMyClient.fromMap(Map<String, dynamic> map) {
    return ForMyClient(
      title: map['title'] as String,
      discription: map['discription'] as String,
      icon: map['icon'] as String,
    );
  }
}
