import '../../domain/entities/teacher.dart';

class TeacherModel {
  final String id;
  final String name;
  final String subjectName;
  final int status;

  const TeacherModel({
    required this.id,
    required this.name,
    required this.subjectName,
    required this.status,
  });

  factory TeacherModel.fromJson(Map<String, dynamic> json) => TeacherModel(
    id: json['id'] as String,
    name: json['name'] as String,
    subjectName: json['subject_name'] as String,
    status: json['status'] as int,
  );

  Teacher toEntity() => Teacher(
    id: id,
    fullName: name,
    subject: subjectName,
    isActive: status == 1,
  );
}