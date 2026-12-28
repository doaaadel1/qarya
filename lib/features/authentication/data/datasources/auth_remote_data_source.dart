import 'package:dio/dio.dart';
import '../../../../core/network/dio_helper.dart';
import '../../../../core/network/api_constants.dart';

class AuthRemoteDataSource {
  final DioHelper dioHelper;

  AuthRemoteDataSource(this.dioHelper);

  Future<Response> register({
  required String name,
  required String email,
  required String phoneNumber,
  required String password,
}) async {
  final formData = FormData.fromMap({
    'Name': name,
    'Email': email,
    'PhoneNumber': phoneNumber,
    'Password': password,
  });

  return await dioHelper.postData(
    url: ApiConstants.register,
    data: formData,
  );
}
}