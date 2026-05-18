import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/app_config.dart';
import 'package:digital_business_card/provider/base_provider.dart';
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

class CreatePetInfoProvider extends BaseProvider {
  bool _showEmail = true;

  bool get showEmail => _showEmail;

  set showEmail(bool value) {
    _showEmail = value;
    customNotify();
  }

  bool _showVetName = true;

  bool get showVetName => _showVetName;

  set showVetName(bool value) {
    _showVetName = value;
    customNotify();
  }

  bool _showVetAddress = true;

  bool get showVetAddress => _showVetAddress;

  set showVetAddress(bool value) {
    _showVetAddress = value;
    customNotify();
  }

  bool _showVaccineInfo = true;

  bool get showVaccineInfo => _showVaccineInfo;

  set showVaccineInfo(bool value) {
    _showVaccineInfo = value;
    customNotify();
  }

  String? docId;

  dynamic _image;

  dynamic get image => _image;

  set image(dynamic value) {
    _image = value;
    customNotify();
  }

  Future<void> saveCard(
    BuildContext context,
    String petName,
    String ownerName,
    String contactNumber,
    String email,
    String vetName,
    String vetAddress,
    String vaccineInfo,
  ) async {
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
        'petName': petName,
        'ownerName': ownerName,
        'contactNumber': contactNumber,
        'email': email,
        'vetName': vetName,
        'vetAddress': vetAddress,
        'vaccineInfo': vaccineInfo,
        'showEmail': showEmail,
        'showVetName': showVetName,
        'showVetAddress': showVetAddress,
        'showVaccineInfo': showVaccineInfo,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      DocumentReference<Map<String, dynamic>>? docRef;

      if (docId == null) {
        docRef = await FirestoreService.addData(
          collection: ApiConstants.petCollection,
          data: request,
        );
      } else {
        await FirestoreService.updateData(
          collection: ApiConstants.petCollection,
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
                    '${AppConfig.webAppUrl}${ApiConstants.petCollection}?id=${docRef?.id}',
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

  Future<void> selectPhoto(BuildContext context) async {
    ImagePickerService.showPicker(
      context: context,
      onImagePicked: (File file) {
        image = file;
      },
      cropStyle: CropStyle.rectangle,
      cropAspectRatioPreset: CropAspectRatioPreset.ratio4x3,
    );
  }
}
