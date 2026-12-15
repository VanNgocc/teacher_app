import '../models/teacher_model.dart';

abstract class TeacherRemoteDataSource {
  Future<List<TeacherModel>> fetchTeachers();
}

enum FakeScenario { success, empty, error }

class FakeTeacherRemoteDataSource implements TeacherRemoteDataSource {
  final FakeScenario scenario;
  const FakeTeacherRemoteDataSource({this.scenario = FakeScenario.success});

  @override
  Future<List<TeacherModel>> fetchTeachers() async {
    await Future.delayed(const Duration(seconds: 1));

    switch (scenario) {
      case FakeScenario.error:
        throw Exception('Network error');
      case FakeScenario.empty:
        return [];
      case FakeScenario.success:
        final json = <Map<String, dynamic>>[
          {'id': '1', 'name': 'Nguyễn Văn An', 'subject_name': 'Toán', 'status': 1},
          {'id': '2', 'name': 'Trần Thị Bình', 'subject_name': 'Văn', 'status': 1},
          {'id': '3', 'name': 'Lê Văn Cường', 'subject_name': 'Lý', 'status': 0},
          {'id': '4', 'name': 'Phạm Thị Dung', 'subject_name': 'Anh', 'status': 1},
        ];
        return json.map(TeacherModel.fromJson).toList();
    }
  }
}