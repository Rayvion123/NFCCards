import 'dart:io';
import 'dart:typed_data';
import 'package:digital_business_card/helpers/common_function.dart';
import 'package:flutter/material.dart';
import 'package:nfc_manager/ndef_record.dart';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:nfc_manager_ndef/nfc_manager_ndef.dart';

class NfcWriteService {
  NfcWriteService._();

  static Future<void> writeUrl({
    required BuildContext context,
    required String url,
    required VoidCallback onSuccess,
    required Function(String error) onError,
    Widget? androidBottomSheet,
  }) async {
    try {
      _stopSessionSafely();

      final NfcAvailability isAvailable = await NfcManager.instance
          .checkAvailability();
      if (NfcAvailability.enabled != isAvailable) {
        onError('NFC not available on this device');
        return;
      }

      _handleAndroid(
        context: context,
        bottomSheet: androidBottomSheet,
        onSuccess: onSuccess,
        onError: onError,
      );
    } catch (e) {
      onError(e.toString());
    }
  }

  /// ANDROID
  static void _handleAndroid({
    required BuildContext context,
    required Widget? bottomSheet,
    required VoidCallback onSuccess,
    required Function(String error) onError,
  }) {
    if (bottomSheet == null) {
      onError('Android NFC UI not provided');
      return;
    }

    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => bottomSheet,
    ).then((result) {
      if (result == true) {
        onSuccess();
      }
    });
  }

  /// IOS
  static Future<void> writeOniOS({
    required String url,
    required VoidCallback onSuccess,
    required Function(String error) onError,
  }) async {
    _stopSessionSafely();

    final NfcAvailability isAvailable = await NfcManager.instance
        .checkAvailability();
    if (NfcAvailability.enabled != isAvailable) {
      onError('NFC not available on this device');
      return;
    }

    await NfcManager.instance.startSession(
      pollingOptions: {NfcPollingOption.iso14443},
      onDiscovered: (tag) async {
        try {
          final tech = Ndef.from(tag);
          if (tech == null || !tech.isWritable) {
            await _stopSessionSafely();
            onError('Tag is not writable or compatible');
            return;
          }

          final message = CommonFunction.buildUriMessage(url);

          await tech.write(message: message);
          await _stopSessionSafely();
          onSuccess();
        } catch (e) {
          await _stopSessionSafely();
          onError(e.toString());
        }
      },
    );
  }

  /// SAFE SESSION STOP
  static Future<void> _stopSessionSafely() async {
    try {
      await NfcManager.instance.stopSession();
    } catch (_) {
      // ignore
    }
  }
}
