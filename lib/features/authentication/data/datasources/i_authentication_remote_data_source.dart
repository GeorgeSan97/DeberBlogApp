import 'package:blog_app/core/errors/exceptions.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class IAuthenticationRemoteDataSource {
  Future<String> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<String> loginWithEmailPassword({
    required String email,
    required String password,
  });
}

class AuthenticationRemoteDataSourceImplementation
    implements IAuthenticationRemoteDataSource {
  final SupabaseClient supabaseClient;

  AuthenticationRemoteDataSourceImplementation(this.supabaseClient);

  @override
  Future<String> loginWithEmailPassword({
    required String email,
    required String password,
  }) {
    throw UnimplementedError();
  }
  
  @override
  Future<String> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signUp(
        email: email,
        password: password,
        data: {
          'name': name,
          'email': email,
        },
      );

      if (response.user == null) {
        throw const ServerException('No se pudo crear el usuario. El ID de usuario es nulo.');
      }

      // Crear perfil de usuario en la tabla 'profiles'
      await supabaseClient.from('profiles').upsert({
        'id': response.user!.id,
        'email': email,
        'name': name,
        'created_at': DateTime.now().toIso8601String(),
      });

      return response.user!.id;
    } on AuthException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
