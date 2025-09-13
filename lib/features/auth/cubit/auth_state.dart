abstract class AuthState {}

class AuthInit extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSucces extends AuthState {
  final String message;

  AuthSucces({required this.message});
}

class AuthError extends AuthState {
  final String error;

  AuthError({required this.error});
}
