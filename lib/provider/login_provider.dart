import 'package:digital_business_card/enums/view_state.dart';
import 'package:digital_business_card/helpers/shared_pref.dart';
import 'package:digital_business_card/helpers/toast_helper.dart';
import 'package:digital_business_card/provider/base_provider.dart';
import 'package:digital_business_card/routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class LoginProvider extends BaseProvider {
  Future<void> loginWithEmail(
      BuildContext context,
      String email,
      String password,
      ) async {
    setState(ViewState.busy);

    try {
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = userCredential.user;
      if (user != null) {
        SharedPref.prefs?.setBool(SharedPref.isLoggedIn, true);
        SharedPref.prefs?.setString(
          SharedPref.email,
          user.email ?? '',
        );

        context.go(AppPaths.dashboard);
      }
    }

    // 🔥 Firebase handles network internally (WEB SAFE)
    on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          _showError('No account found with this email.');
          break;

        case 'wrong-password':
          _showError('Incorrect password. Please try again.');
          break;

        case 'invalid-email':
          _showError('Please enter a valid email address.');
          break;

        case 'user-disabled':
          _showError('This account has been disabled.');
          break;

        case 'too-many-requests':
          _showError('Too many attempts. Try again later.');
          break;

        case 'network-request-failed':
          _showError('No internet connection. Please check your network.');
          break;

        default:
          _showError(e.message ?? 'Login failed. Please try again.');
      }
    }

    // 🌐 WEB + MOBILE fallback
    catch (e) {
      _showError('Something went wrong. Please try again.');
      debugPrint('Login error: $e');
    } finally {
      setState(ViewState.idle);
    }
  }

  void _showError(String message) {
    ToastHelper.showErrorMessage(message);
  }
}
