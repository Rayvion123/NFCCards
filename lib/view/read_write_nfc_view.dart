import 'package:digital_business_card/constants/assets_resource.dart';
import 'package:digital_business_card/constants/color_constants.dart';
import 'package:digital_business_card/helpers/extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:nfc_manager/nfc_manager.dart';
import '../provider/read_write_nfc_provider.dart';
import 'base_view.dart';

class ReadWriteNfcView extends StatefulWidget {
  final String url;

  const ReadWriteNfcView({super.key, required this.url});

  @override
  ReadWriteNfcViewState createState() => ReadWriteNfcViewState();
}

class ReadWriteNfcViewState extends State<ReadWriteNfcView> {
  @override
  Widget build(BuildContext context) {
    return BaseView<ReadWriteNfcProvider>(
      onModelReady: (provider) {
        provider.tagWrite(context, widget.url);
      },
      builder: (context, provider, _) => Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        color: Colors.transparent,
        child: Wrap(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(24)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 24),
                    child: Text(
                      "ready_to_scan".tr(),
                    ).semiBold(color: ColorConstants.color000000, fontSize: 20),
                  ),

                  Lottie.asset(
                    AssetsResource.scanJson,
                    width: 200,
                    repeat: !provider.isScanned,
                    reverse: !provider.isScanned,
                    height: 200,
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 24),
                    child: Text(
                      "hold_your_iphone".tr(),
                    ).regular(color: ColorConstants.color000000, fontSize: 16),
                  ),
                  SizedBox(height: 24),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: TextButton(
                        style: ButtonStyle(
                          padding: MaterialStateProperty.all<EdgeInsets>(
                            const EdgeInsets.only(
                              left: 50,
                              right: 50,
                              top: 12,
                              bottom: 12,
                            ),
                          ),
                          backgroundColor: MaterialStateProperty.all<Color>(
                            Colors.black,
                          ),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                        ),
                        onPressed: () async {
                          await NfcManager.instance.stopSession().then((value) {
                            Navigator.pop(context);
                          });
                        },
                        child: Text(
                          "cancel".tr(),
                        ).bold(color: ColorConstants.colorFFFFFF, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
