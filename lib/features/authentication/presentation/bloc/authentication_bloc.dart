import 'package:blog_app/features/authentication/domain/usecases/user_sign_up_usecase_implementation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  // inyección de dependencias
  final UserSignUpUseCaseImplementation _useCaseImplementation;

  AuthenticationBloc({
    required UserSignUpUseCaseImplementation useCaseImplementation,
  }) : _useCaseImplementation = useCaseImplementation,
       super(AuthenticationInitialState()) {
    on<AuthenticationSignUpEvent>((event, emit) async {
      // llamar al usecase de tipo (UserSignUpUseCaseImplementation)
      // y pasar como parámetro la clase (UserSignUpUseCaseParams), a esta
      // clase pasar los parámetros (name, email, password) enviados por
      // la clase de evento (AuthenticationSignUpEvent)
      final response = await _useCaseImplementation(
        UserSignUpUseCaseParams(
          name: event.name,
          email: event.email,
          password: event.password,
        ),
      );
      response.fold(
        // regresar una cadena con el texto del porqué del fallo.
        (failure) => emit(AuthenticationFailureState(failure.message)),
        // regresa la respuesta de Supabase, es decir el userId.
        (userId) => emit(AuthenticationSuccessState(userId)),
      );
    });
  }
}
