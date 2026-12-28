import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/auth_repository.dart';
import 'register_state.dart';
import 'package:dio/dio.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository repository;

  RegisterCubit(this.repository) : super(RegisterInitial());

  
  Future<void> register({
  required String name,
  required String email,
  required String phoneNumber,
  required String password,
}) async {
  emit(RegisterLoading());

  try {
    await repository.register(
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
    );

    emit(RegisterSuccess());
  } on DioException catch (error) {
    final responseData = error.response?.data;

    String message = 'Something went wrong';

    if (responseData is Map && responseData['message'] is String) {
      message = responseData['message'];
    }

    emit(RegisterError(message));
  } catch (error) {
    emit(RegisterError('Something went wrong'));
  }
}
}