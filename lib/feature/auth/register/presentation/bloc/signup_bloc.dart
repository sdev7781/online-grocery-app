
import 'package:flutter_bloc/flutter_bloc.dart';

import 'signup_event.dart';
import 'signup_state.dart';
import '../repo/register_repo.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterRepo registerRepo;

  RegisterBloc(this.registerRepo) : super(RegisterInitial()) {
    on<RegisterSubmitted>(_onRegisterSubmitted);
  }

  Future<void> _onRegisterSubmitted(
      RegisterSubmitted event,
      Emitter<RegisterState> emit,
      ) async {
    emit(RegisterLoading());

    try {
      final data = await registerRepo.registerUser(
        name: event.name,
        email: event.email,
        password: event.password,
        mobile: event.mobile,
        gender: event.gender,
      );

      emit(RegisterSuccess(data));
    } catch (e) {
      emit(
        RegisterFailure(
          e.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }
}
