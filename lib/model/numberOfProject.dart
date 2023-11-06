class NumberOfProject {
  final String total;
  final String firestTitle;
  final String secondTitle;

  NumberOfProject({
    required this.total,
    required this.firestTitle,
    required this.secondTitle,
  });

  NumberOfProject copyWith({
    String? total,
    String? firestTitle,
    String? secondTitle,
  }) {
    return NumberOfProject(
      total: total ?? this.total,
      firestTitle: firestTitle ?? this.firestTitle,
      secondTitle: secondTitle ?? this.secondTitle,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'total': total,
      'firestTitle': firestTitle,
      'secondTitle': secondTitle,
    };
  }

  factory NumberOfProject.fromMap(Map<String, dynamic> map) {
    return NumberOfProject(
      total: map['total'] as String,
      firestTitle: map['firestTitle'] as String,
      secondTitle: map['secondTitle'] as String,
    );
  }
}
