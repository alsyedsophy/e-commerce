import 'package:e_commerce/core/utils/service_locator.dart';
import 'package:e_commerce/features/auth/cubit/auth_state.dart';
import 'package:e_commerce/features/auth/repo/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInit());

  // AuthRepo _authRepo;

  Future<void> login(String username, String password) async {
    emit(AuthLoading());
    await sl<AuthRepo>().login(username: username, password: password).then((
      value,
    ) {
      value.fold(
        (error) {
          emit(AuthError(error: error));
        },
        (message) {
          emit(AuthSucces(message: "Login Successfully"));
        },
      );
    });
  }
}
