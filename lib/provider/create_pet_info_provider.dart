import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/app_config.dart';
import 'package:digital_business_card/provider/base_provider.dart';
import 'package:digital_business_card/services/image_picker_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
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
  File? _image;

  File? get image => _image;

  set image(File? value) {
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
      final imageUrl = await ImagePickerService.uploadImage(image!);

      final docRef = await FirestoreService.addData(
        collection: ApiConstants.petCollection,
        data: {
          'imageUrl': imageUrl,
          'petName': petName,
          'ownerName': ownerName,
          'contactNumber': contactNumber,
          'email': email,
          'vetName': vetName,
          'vetAddress': vetAddress,
          'vaccineInfo': vaccineInfo,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
      );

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

          okayButtonText: 'write_tag'.tr(),
          okayButtonClick: () async {
            await CommonFunction.writeUrl(
              context: context,
              url:
                  '${AppConfig.webAppUrl}${ApiConstants.petCollection}?id=${docRef.id}',
            );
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
      }, cropStyle: CropStyle.rectangle, cropAspectRatioPreset: CropAspectRatioPreset.ratio4x3,
    );
  }


}
