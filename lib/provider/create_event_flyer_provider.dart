import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/provider/base_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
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
import '../widgets/custom_bottom_sheet.dart' show CustomBottomSheet;
import '../widgets/image_view.dart';

class CreateEventFlyerProvider extends BaseProvider {
  DateTime? _selectedDate;

  DateTime? get selectedDate => _selectedDate;

  set selectedDate(DateTime? value) {
    _selectedDate = value;
    customNotify();
  }

  TimeOfDay? _selectedTime;

  TimeOfDay? get selectedTime => _selectedTime;

  set selectedTime(TimeOfDay? value) {
    _selectedTime = value;
    customNotify();
  }

  File? _image;

  File? get image => _image;

  set image(File? value) {
    _image = value;
    customNotify();
  }

  Future<void> saveCard(
    BuildContext context, {
    required String eventName,
    required String about,
    required String highlights,
    required String venueName,
    required String address,
    required String mobile,
    required String email,
    required String website,
    required String ticketLink,
    required String fbLink,
    required String instaLink,
    required String tiktokLink,
  }) async {
    if (image == null) {
      ToastHelper.showErrorMessage('Please select a photo');
      return;
    }
    setState(ViewState.busy);

    try {
      final imageUrl = await ImagePickerService.uploadImage(image!);

      final docRef = await FirestoreService.addData(
        collection: ApiConstants.eventCollection,
        data: {
          'imageUrl': imageUrl,
          'eventName': eventName,
          'about': about,
          'highlights': highlights,
          'venueName': venueName,
          'address': address,
          'mobile': mobile,
          'email': email,
          'website': website,
          'ticketLink': ticketLink,
          'fbLink': fbLink,
          'instaLink': instaLink,
          'dateTime': CommonFunction.combineDateAndTime(
            selectedDate,
            selectedTime,
          ),
          'tiktokLink': tiktokLink,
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
                  '${AppConfig.webAppUrl}${ApiConstants.eventCollection}?id=${docRef.id}',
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
      },
      cropStyle: CropStyle.rectangle,
      cropAspectRatioPreset: CropAspectRatioPreset.ratio4x3,
    );
  }

  Future<void> showDatePicker(BuildContext context) async {
    final date = await CommonFunction.pickDate(context);

    if (date != null) {
      selectedDate = date;
    }
  }

  Future<void> selectTime(BuildContext context) async {
    final time = await CommonFunction.pickTime(context);

    if (time != null) {
      selectedTime = time;
    }
  }
}
