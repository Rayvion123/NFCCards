import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';
import '../enums/view_state.dart';
import '../helpers/toast_helper.dart';
import '../locator.dart';
import '../services/api.dart';

class BaseProvider extends ChangeNotifier {
  ViewState _state = ViewState.idle;

  ViewState get state => _state;

  Api api = locator<Api>();

  bool _isDisposed = false;

  void setState(ViewState viewState) {
    if (!_isDisposed) {
      _state = viewState;
      notifyListeners();
    }
  }

  void customNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  void handleFirebaseError(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        ToastHelper.showErrorMessage('Permission denied');
        break;
      case 'unavailable':
        ToastHelper.showErrorMessage('Service unavailable. Check internet.');
        break;
      case 'deadline-exceeded':
        ToastHelper.showErrorMessage('Request timeout');
        break;
      default:
        ToastHelper.showErrorMessage(e.message ?? 'Firebase error');
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
