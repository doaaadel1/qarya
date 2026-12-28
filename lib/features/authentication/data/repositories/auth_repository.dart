import 'package:dio/dio.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepository(this.remoteDataSource);

  Future<Response> register({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    return await remoteDataSource.register(
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
    );
  }
}