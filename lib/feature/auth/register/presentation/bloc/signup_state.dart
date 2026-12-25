
abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final Map<String, dynamic> userData;

  RegisterSuccess(this.userData);
}

class RegisterFailure extends RegisterState {
  final String error;

  RegisterFailure(this.error);
}
