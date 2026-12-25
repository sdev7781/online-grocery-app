
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repo/login_repo.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepo loginRepo;

  LoginBloc(this.loginRepo) : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
      LoginSubmitted event,
      Emitter<LoginState> emit,
      ) async {
    emit(LoginLoading());

    try {
      final data = await loginRepo.loginUser(
        email: event.email,
        password: event.password,
      );

      emit(LoginSuccess(data));
    } catch (e) {
      emit(
        LoginFailure(
          e.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }
}
