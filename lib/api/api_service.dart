import 'package:dio/dio.dart';
import 'package:kbdsi_mobile/db/auth_repository.dart';
import 'package:kbdsi_mobile/model/login_model.dart';
import 'package:kbdsi_mobile/model/logout_model.dart';
import 'package:kbdsi_mobile/model/refresh_token_model.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class ApiService {
  static const String _baseUrl =
      "https://groupware-kb.fanintek.com/services/api/v1/third-party";

  final Dio dio = Dio();
  final dioRefresh = Dio();
  final AuthRepository authRepository;

  ApiService({required this.authRepository}) {
    dio.interceptors.addAll([
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final tokenExp = await authRepository.getTokenExpiry();
          final refToken = await authRepository.getRefreshToken();

          if (tokenExp != null && DateTime.now().isAfter(tokenExp)) {
            await fetchToken(refToken);
          }

          final newToken = await authRepository.getToken();
          if (newToken != null) {
            options.headers['Authorization'] = 'Bearer $newToken';
          }
          return handler.next(options);
        },
        onError: (DioException error, handler) async {
          if (error.response?.statusCode == 401) {
            final refreshToken = await authRepository.getRefreshToken();
            final refreshed = await fetchToken(refreshToken);

            if (refreshed.success == true) {
              final newToken = await authRepository.getToken();
              error.requestOptions.headers['Authorization'] =
                  'Bearer $newToken';
              final cloneReq = await dio.fetch(error.requestOptions);
              return handler.resolve(cloneReq);
            }
          }
          return handler.next(error);
        },
      ),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        compact: false,
      ),
    ]);
  }

  Future<RefreshTokenModel> fetchToken(String? refreshToken) async {
    const String url = "$_baseUrl/auth/refresh";
    try {
      final response = await dioRefresh.post(
        url,
        data: {'refreshToken': refreshToken},
        options: Options(headers: {"Content-Type": "application/json"}),
      );

      if (response.statusCode == 200) {
        final model = RefreshTokenModel.fromJson(response.data);

        if (model.success == true && model.data != null) {
          await authRepository.saveToken(model.data!.accessToken ?? '');
          await authRepository.saveRefreshToken(model.data!.refreshToken ?? '');
          await authRepository.saveTokenExpiry(model.data!.expiresIn ?? 10000);
        }
        return model;
      } else {
        throw Exception('Failed to Login : ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        return RefreshTokenModel.fromJson(e.response!.data);
      } else {
        throw Exception('Network Error : ${e.message}');
      }
    }
  }

  Future<LoginModel> fetchLogin(String nip, String password) async {
    const String url = "$_baseUrl/auth/login";
    try {
      final response = await dio.post(
        url,
        data: {'nip': nip, 'password': password},
        options: Options(
          headers: {
            "Accept": "application/json",
            "Content-Type": "application/json",
          },
        ),
      );

      if (response.statusCode == 200) {
        return LoginModel.fromJson(response.data);
      } else {
        throw Exception('Failed to Login : ${response.statusCode}');
      }
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          throw Exception('Connection timeout. Please try again later.');
        case DioExceptionType.sendTimeout:
          throw Exception('Send timeout. Please try again.');
        case DioExceptionType.receiveTimeout:
          throw Exception('Receive timeout. Please try again.');
        case DioExceptionType.connectionError:
          throw Exception('No internet connection. Please check your network.');
        case DioExceptionType.badResponse:
          if (e.response?.data != null) {
            return LoginModel.fromJson(e.response!.data);
          }
          throw Exception('Bad response: ${e.response?.statusCode}');
        case DioExceptionType.cancel:
          throw Exception('Request was cancelled.');
        case DioExceptionType.unknown:
        default:
          throw Exception('Unexpected error: ${e.message}');
      }
    }
  }

  Future<LogoutModel> fetchLogout(String token) async {
    const String url = "$_baseUrl/auth/logout";
    try {
      final response = await dio.post(
        url,
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );

      if (response.statusCode == 200) {
        return LogoutModel.fromJson(response.data);
      } else {
        throw Exception('Failed to Logout ${response.statusCode}');
      }
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          throw Exception('Connection timeout. Please try again later.');
        case DioExceptionType.sendTimeout:
          throw Exception('Send timeout. Please try again.');
        case DioExceptionType.receiveTimeout:
          throw Exception('Receive timeout. Please try again.');
        case DioExceptionType.connectionError:
          throw Exception('No internet connection. Please check your network.');
        case DioExceptionType.badResponse:
          if (e.response?.data != null) {
            return LogoutModel.fromJson(e.response!.data);
          }
          throw Exception('Bad response: ${e.response?.statusCode}');
        case DioExceptionType.cancel:
          throw Exception('Request was cancelled.');
        case DioExceptionType.unknown:
        default:
          throw Exception('Unexpected error: ${e.message}');
      }
    }
  }
}
