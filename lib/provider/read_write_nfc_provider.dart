import 'package:digital_business_card/helpers/common_function.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:nfc_manager/nfc_manager.dart';
import '../helpers/toast_helper.dart';
import 'base_provider.dart';
import 'package:nfc_manager_ndef/nfc_manager_ndef.dart';

class ReadWriteNfcProvider extends BaseProvider {
  bool _isScanned = false;

  bool get isScanned => _isScanned;

  set isScanned(bool value) {
    _isScanned = value;
    customNotify();
  }

  Future<void> tagWrite(BuildContext context, String url) async {
    NfcManager.instance.startSession(
      onDiscovered: (NfcTag tag) async {
        try {
          var tech = Ndef.from(tag);
          if (tech == null || !tech.isWritable) {
            Navigator.pop(context);
            await NfcManager.instance.stopSession();
            ToastHelper.showErrorMessage('tag_is_not_compatible_with'.tr());
            return;
          }

          final message = CommonFunction.buildUriMessage(url);

          await tech
              .write(message: message)
              .whenComplete(() async {
                NfcManager.instance.stopSession();
                isScanned = true;
                Future.delayed(const Duration(milliseconds: 300), () {
                  Navigator.pop(context, true);
                });
              })
              .onError((error, stackTrace) {
                ToastHelper.showErrorMessage(error.toString());
                Navigator.pop(context);
                NfcManager.instance.stopSession();
              });
        } catch (e) {
          return;
        }
      },
      pollingOptions: {NfcPollingOption.iso14443},
    );
  }
}
