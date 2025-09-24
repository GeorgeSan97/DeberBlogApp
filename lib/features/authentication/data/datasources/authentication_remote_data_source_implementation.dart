import 'package:blog_app/core/errors/exceptions.dart';
import 'package:blog_app/core/supabase_config.dart';
import 'package:blog_app/features/authentication/data/datasources/i_authentication_remote_data_source.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthenticationRemoteDataSourceImplementation
    implements IAuthenticationRemoteDataSource {
  @override
  Future<String> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await SupabaseConfig.client.auth.signUp(
        email: email,
        password: password,
        data: {'name': name, 'email': email},
      );

      if (response.user == null) {
        throw const ServerException('Failed to create user');
      }

      // Create user profile in the 'profiles' table
      await SupabaseConfig.client.from('profiles').upsert({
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
