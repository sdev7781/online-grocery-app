
abstract class RegisterEvent {}

class RegisterSubmitted extends RegisterEvent {
  final String name;
  final String email;
  final String password;
  final String mobile;
  final String gender;

  RegisterSubmitted({
    required this.name,
    required this.email,
    required this.password,
    required this.mobile,
    required this.gender,
  });
}
