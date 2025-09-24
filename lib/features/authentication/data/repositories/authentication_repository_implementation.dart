import 'package:blog_app/core/errors/exceptions.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/features/authentication/data/datasources/i_authentication_remote_data_source.dart';
import 'package:blog_app/features/authentication/domain/repositories/i_authentication_repository.dart';
import 'package:fpdart/fpdart.dart';

class AuthenticationRepositoryImplementation
    implements IAuthenticationRepository {
  // para aplicar inyección de dependencias
  final IAuthenticationRemoteDataSource iAuthenticationRemoteDataSource;

  const AuthenticationRepositoryImplementation(
      this.iAuthenticationRemoteDataSource);

  @override
  Future<Either<Failure, String>> loginWithEmailPassword(
      {required String email, required String password}) {
    throw UnimplementedError();
  }
  
  @override
  Future<Either<Failure, String>> signUpWithEmailPassword(
    {required String name,
     required String email,
      required String password})async {
   try {
  // llamar a la capa de datos (datasources)
  final userId =
      await iAuthenticationRemoteDataSource.signUpWithEmailPassword(
          name: name, email: email, password: password);

  // si todo es correcto retornar el userID
  return right(userId);
} on ServerException catch (e) {
  // si hay una excepción retornar el texto de la clase (Failure)
  return left(Failure(e.message));
}
  }
}