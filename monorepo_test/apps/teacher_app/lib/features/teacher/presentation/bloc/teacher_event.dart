sealed class TeacherEvent {
  const TeacherEvent();
}

final class TeacherLoadRequested extends TeacherEvent {
  const TeacherLoadRequested();
}

final class TeacherRefreshRequested extends TeacherEvent {
  const TeacherRefreshRequested();
}
