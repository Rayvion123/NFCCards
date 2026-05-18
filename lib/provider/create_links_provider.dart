import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/provider/base_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_cropper/image_cropper.dart';

import '../app_config.dart';
import '../constants/api_constants.dart';
import '../constants/assets_resource.dart';
import '../constants/color_constants.dart';
import '../enums/view_state.dart';
import '../helpers/common_function.dart';
import '../helpers/toast_helper.dart';
import '../services/firebase_service.dart';
import '../services/image_picker_service.dart';
import '../widgets/common_dialog_view.dart';
import '../widgets/custom_bottom_sheet.dart';
import '../widgets/image_view.dart';

class CreateLinksProvider extends BaseProvider {
  String? docId;

  // Toggle States
  bool _isWebOn = true;
  bool _isEmailOn = true;
  bool _isLinkedInOn = true;
  bool _isGitHubOn = true;
  bool _isTwitterOn = true;

  bool _isContactOn = true;

  bool get isContactOn => _isContactOn;

  set isContactOn(bool value) {
    _isContactOn = value;
    customNotify();
  }

  bool get isWebOn => _isWebOn;

  set isWebOn(bool value) {
    _isWebOn = value;
    customNotify();
  }

  bool get isEmailOn => _isEmailOn;

  set isEmailOn(bool value) {
    _isEmailOn = value;
    customNotify();
  }

  bool get isLinkedInOn => _isLinkedInOn;

  set isLinkedInOn(bool value) {
    _isLinkedInOn = value;
    customNotify();
  }

  bool get isGitHubOn => _isGitHubOn;

  set isGitHubOn(bool value) {
    _isGitHubOn = value;
    customNotify();
  }

  bool get isTwitterOn => _isTwitterOn;

  set isTwitterOn(bool value) {
    _isTwitterOn = value;
    customNotify();
  }

  dynamic _image;

  dynamic get image => _image;

  set image(dynamic value) {
    _image = value;
    customNotify();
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

  Future<void> saveCard(
    BuildContext context, {
    String? name,
    String? job,
    String? address,
    String? contact,
    String? website,
    String? email,
    String? linkedIn,
    String? github,
    String? twitter,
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
        'address': address,
        'contact': contact,
        'website': website,
        'email': email,
        'linkedIn': linkedIn,
        'github': github,
        'twitter': twitter,
        'isContactOn': isContactOn,
        'isWebOn': isWebOn,
        'isEmailOn': isEmailOn,
        'isLinkedInOn': isLinkedInOn,
        'isGitHubOn': isGitHubOn,
        'isTwitterOn': isTwitterOn,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      DocumentReference<Map<String, dynamic>>? docRef;

      if (docId == null) {
        docRef = await FirestoreService.addData(
          collection: ApiConstants.digitalCollection,
          data: request,
        );
      } else {
        await FirestoreService.updateData(
          collection: ApiConstants.digitalCollection,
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
              color: Theme.of(context).primaryColor,
            ),
          ),

          okayButtonText: docId == null ? 'write_tag'.tr() : 'Done',
          okayButtonClick: () async {
            if (docId == null) {
              await CommonFunction.writeUrl(
                context: context,
                url:
                    '${AppConfig.webAppUrl}${ApiConstants.digitalCollection}?id=${docRef?.id}',
              );
            } else {
              context.pop();
              context.pop();
            }
          },
          okayTextColor: ColorConstants.colorFFFFFF,
          okayButtonColor: Theme.of(context).primaryColor,
          okayButtonBorderColor: Theme.of(context).primaryColor,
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
}
