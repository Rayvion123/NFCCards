import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/app_config.dart';
import 'package:digital_business_card/provider/base_provider.dart';
import 'package:digital_business_card/routes.dart';
import 'package:digital_business_card/services/image_picker_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_cropper/image_cropper.dart';
import '../constants/api_constants.dart';
import '../constants/assets_resource.dart';
import '../constants/color_constants.dart';
import '../enums/view_state.dart';
import '../helpers/common_function.dart';
import '../helpers/toast_helper.dart';
import '../services/firebase_service.dart';
import '../widgets/common_dialog_view.dart';
import '../widgets/custom_bottom_sheet.dart';
import '../widgets/image_view.dart';

class CreateBusinessCardProvider extends BaseProvider {
  String? docId;

  // Toggle States for links
  bool _isContactOn = true;
  bool _isEmailOn = true;
  bool _isWebOn = true;
  bool _isOtherLinkOn = true;

  bool get isContactOn => _isContactOn;

  set isContactOn(bool value) {
    _isContactOn = value;
    customNotify();
  }

  bool get isEmailOn => _isEmailOn;

  set isEmailOn(bool value) {
    _isEmailOn = value;
    customNotify();
  }

  bool get isWebOn => _isWebOn;

  set isWebOn(bool value) {
    _isWebOn = value;
    customNotify();
  }

  bool get isOtherLinkOn => _isOtherLinkOn;

  set isOtherLinkOn(bool value) {
    _isOtherLinkOn = value;
    customNotify();
  }

  dynamic _image;

  dynamic get image => _image;

  set image(dynamic value) {
    _image = value;
    customNotify();
  }

  Future<void> saveCard(BuildContext context, {
    String? name,
    String? job,
    String? company,
    String? address,
    String? contact,
    String? email,
    String? website,
    String? otherLink,
  }) async {
    if (image == null) {
      ToastHelper.showErrorMessage('Please select a photo');
      return;
    }
    setState(ViewState.busy);

    try {
      final imageUrl = image is File
          ? await ImagePickerService.uploadImage(image!)
          : image;

      var request = {
        'imageUrl': imageUrl,
        'name': name,
        'job': job,
        'company': company,
        'address': address,
        'contact': contact,
        'email': email,
        'website': website,
        'otherLink': otherLink,
        'isContactOn': isContactOn,
        'isEmailOn': isEmailOn,
        'isWebOn': isWebOn,
        'isOtherLinkOn': isOtherLinkOn,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };


      DocumentReference<Map<String, dynamic>>? docRef;

      if (docId == null) {
        docRef = await FirestoreService.addData(
          collection: ApiConstants.businessCollection,
          data: request,
        );
      } else {
        await FirestoreService.updateData(
          collection: ApiConstants.businessCollection,
          docId: docId!,
          data: request,
        );
      }


      CustomBottomSheet.show(
        context: context,
        isDismissible: true,
        enableDrag: true,
        child: CommonDialogView(
          title: 'success'.tr(),
          subTitle: 'card_saved_successfully'.tr(),
          icon: SizedBox(
            width: 68,
            height: 68,
            child: ImageView(
              path: AssetsResource.icSuccess,
              color: Theme
                  .of(context)
                  .primaryColor,
            ),
          ),

          okayButtonText: docId == null ? 'write_tag'.tr() : 'Done',
          okayButtonClick: () async {
            if (docId == null) {
              await CommonFunction.writeUrl(
                context: context,
                url:
                '${AppConfig.webAppUrl}${AppPaths.businessCard1}?id=${docRef?.id}',
              );
            } else {
              context.pop();
              context.pop();
            }
          },
          okayTextColor: ColorConstants.colorFFFFFF,
          okayButtonColor: Theme
              .of(context)
              .primaryColor,
          okayButtonBorderColor: Theme
              .of(context)
              .primaryColor,
        ),
      );
    } on FirebaseException catch (e) {
      handleFirebaseError(e);
    } on SocketException {
      ToastHelper.showErrorMessage('No internet connection');
    } catch (e) {
      ToastHelper.showErrorMessage('Something went wrong');
    } finally {
      setState(ViewState.idle);
    }
  }

  Future<void> selectPhoto(BuildContext context) async {
    ImagePickerService.showPicker(
      context: context,
      onImagePicked: (File file) {
        image = file;
      },
      cropStyle: CropStyle.circle,
      cropAspectRatioPreset: CropAspectRatioPreset.square,
    );
  }
}
