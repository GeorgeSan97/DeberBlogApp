part of 'authentication_bloc.dart';

@immutable
sealed class AuthenticationState {
  const AuthenticationState();
}

final class AuthenticationInitialState extends AuthenticationState {}

// clase para controlar el estado de una pagina al cargarse (loading)
final class AuthenticationLoadingState extends AuthenticationState {}

// clase para controlar el estado de una pagina cuando un usuario
// se autentifique de forma correcta (Success)
final class AuthenticationSuccessState extends AuthenticationState {
  final String userId;
  const AuthenticationSuccessState(this.userId);
}

// clase para controlar el estado de una pagina cuando un usuario
// se autentifique y haya un fallo/error (Failure)
final class AuthenticationFailureState extends AuthenticationState {
  final String message;

  const AuthenticationFailureState(this.message);
}