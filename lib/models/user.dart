/// Basic user model for students/wardens.
class UserModel {
  final String id;
  final String name;
  final String email;
  final String role; // 'student' or 'warden'

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  factory UserModel.student({
    required String id,
    required String name,
    required String email,
  }) =>
      UserModel(id: id, name: name, email: email, role: 'student');

  factory UserModel.warden({
    required String id,
    required String name,
    required String email,
  }) =>
      UserModel(id: id, name: name, email: email, role: 'warden');
}

