import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/i_usecase.dart';
import 'package:blog_app/features/authentication/domain/repositories/i_authentication_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserSignUpUseCaseImplementation
    implements IUseCase<String, UserSignUpUseCaseParams> {
  // inyección de dependencias
  final IAuthenticationRepository iAuthenticationRepository;

  UserSignUpUseCaseImplementation(this.iAuthenticationRepository);

  @override
  Future<Either<Failure, String>> call(UserSignUpUseCaseParams params) async {
    return await iAuthenticationRepository.signUpWithEmailPassword(
        name: params.name, email: params.email, password: params.password);
  }
}

class   UserSignUpUseCaseParams {
  final String name;
  final String email;
  final String password;

  const UserSignUpUseCaseParams({
    required this.name,
    required this.email,
    required this.password,
  });
}