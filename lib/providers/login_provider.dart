import 'package:flutter/material.dart';
import 'package:kbdsi_mobile/api/api_service.dart';
import 'package:kbdsi_mobile/common/state_enum.dart';
import 'package:kbdsi_mobile/db/auth_repository.dart';
import 'package:kbdsi_mobile/model/login_model.dart';

class LoginProvider extends ChangeNotifier {
  final ApiService apiService;
  final AuthRepository authRepository;

  LoginProvider({required this.apiService, required this.authRepository});

  late LoginModel _loginModel;
  RequestState? _requestState;
  String _message = "";
  bool isLoadingLogin = false;

  LoginModel get loginModel => _loginModel;
  RequestState? get requestState => _requestState;
  String get message => _message;

  Future<dynamic> postLogin(nip, password) async {
    try {
      _requestState = RequestState.loading;
      isLoadingLogin = true;
      notifyListeners();
      var result = await ApiService(
        authRepository: authRepository,
      ).fetchLogin(nip, password);
      if (result.success == true && result.data != null) {
        _requestState = RequestState.loaded;
        isLoadingLogin = false;
        notifyListeners();
        return _loginModel = result;
      } else if (result.success == false) {
        if (result.error!.message ==
                "You already logged in, please wait until session expired" ||
            result.error!.message ==
                "You already logged in on another device") {
          _requestState = RequestState.error;
          isLoadingLogin = false;
          notifyListeners();
          return _message =
              result.error?.message ?? "Terjadi Kesalahan, Coba lagi nanti";
        }
        _requestState = RequestState.empty;
        isLoadingLogin = false;
        notifyListeners();
        return _message = result.error!.message;
      }
    } catch (e) {
      _requestState = RequestState.error;
      isLoadingLogin = false;
      notifyListeners();
      return _message = e.toString().replaceFirst('Exception: ', '');
    }
  }
}
