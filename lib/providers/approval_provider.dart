import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kbdsi_mobile/common/state_enum.dart';
import 'package:kbdsi_mobile/model/approval_model.dart';

// class ApprovalProvider extends ChangeNotifier{
//   final ApiService apiService;

//   ApprovalProvider({required this.apiService});

//   late ApprovalModel _approvalModel;
//   RequestState? _requestState;
//   String _message = "";
//   bool isLoading = false;

//   ApprovalModel get approvalModel => _approvalModel;
//   RequestState? get requestState => _requestState;
//   String get message => _message;

//   Future<dynamic> getListApproval() async {
//     try {
//       _requestState = RequestState.loading;
//       isLoading = true;
//       notifyListeners();
//       if () {
        
//       }
//       final jsonString = await rootBundle.loadString('assets/dummy_list_approval.json');
//       final jsonMap = json.decode(jsonString);
//       final result = ApprovalModel.fromJson(jsonMap);

//       _requestState = RequestState.loaded;
//       isLoading = false;
//       notifyListeners();
//       return result;

//     } catch (e) {
      
//     }
//   }
// }

class ApprovalProvider extends ChangeNotifier {
  RequestState _requestState = RequestState.empty;
  bool _isLoading = false;
  String _message = '';
  List<Datum> _approvals = [];

  RequestState get requestState => _requestState;
  bool get isLoading => _isLoading;
  String get message => _message;
  List<Datum> get approvals => _approvals;

  Future<void> getListApproval() async {
    _requestState = RequestState.loading;
    _isLoading = true;
    notifyListeners();

    try {
      final jsonString = await rootBundle.loadString('assets/dummy_list_approval.json');
      final jsonMap = json.decode(jsonString);
      final result = ApprovalModel.fromJson(jsonMap);
      _approvals = result.data ?? [];
      _requestState = RequestState.loaded;
    } catch (e) {
      _message = "Terjadi kesalahan saat memuat data: $e";
      _requestState = RequestState.error;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}