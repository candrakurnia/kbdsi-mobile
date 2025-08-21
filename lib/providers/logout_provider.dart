import 'package:flutter/material.dart';
import 'package:kbdsi_mobile/api/api_service.dart';
import 'package:kbdsi_mobile/common/state_enum.dart';
import 'package:kbdsi_mobile/db/auth_repository.dart';
import 'package:kbdsi_mobile/model/logout_model.dart';

class LogoutProvider extends ChangeNotifier {
  final ApiService apiService;
  final AuthRepository authRepository;

  LogoutProvider({required this.apiService, 
  required this.authRepository
  });

  late LogoutModel _logoutModel;
  RequestState? _requestState;
  String _message = "";
  bool isLoading = false;

  LogoutModel? get logoutModel => _logoutModel;
  RequestState? get requestState => _requestState;
  String get message => _message;

  Future<dynamic> postLogout(String token) async {
    try {
      _requestState = RequestState.loading;
      isLoading = true;
      notifyListeners();
      var result = await ApiService(authRepository: authRepository).fetchLogout(token);
      if (result.success == true) {
        _requestState = RequestState.loaded;
        isLoading = false;
        notifyListeners();
        return _logoutModel = result; 
      } else {
        _requestState = RequestState.empty;
        isLoading = false;
        notifyListeners();
        return _message = "Terjadi Kesalahan, Mohon ulangi lagi nanti" ;
      }
    } catch (e) {
      _requestState = RequestState.error;
      isLoading = false;
      notifyListeners();
      return _message = e.toString().replaceFirst('Exception: ', '');
    }
  }




}