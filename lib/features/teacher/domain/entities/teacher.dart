import 'package:equatable/equatable.dart';

class Teacher extends Equatable {
  final String id;
  final String fullName;
  final String subject;
  final bool isActive;

  const Teacher({
    required this.id,
    required this.fullName,
    required this.subject,
    required this.isActive,
  });

  @override
  List<Object?> get props => [id, fullName, subject, isActive];
}