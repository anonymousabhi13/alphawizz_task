import '../../core/constants/api_endpoints.dart';
import '../../core/network/dio_client.dart';
import '../models/user_model.dart';

class AuthRepository {
  final DioClient _dioClient;

  AuthRepository({required DioClient dioClient}) : _dioClient = dioClient;

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _dioClient.post(
      ApiEndpoints.login,
      data: {
        'email': email,
        'password': password,
      },
    );
    final data = response.data['data'];
    return {
      'token': data['token'],
      'user': UserModel.fromJson(data['user']),
    };
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
  }) async {
    final response = await _dioClient.post(
      ApiEndpoints.register,
      data: {
        'name': name,
        'email': email,
        'mobile': mobile,
        'password': password,
      },
    );
    final data = response.data['data'];
    return {
      'token': data['token'],
      'user': UserModel.fromJson(data['user']),
    };
  }
}
