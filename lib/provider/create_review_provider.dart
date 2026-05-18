import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/provider/base_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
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
import '../models/business_hour.dart';
import '../services/firebase_service.dart';
import '../services/image_picker_service.dart';
import '../widgets/common_dialog_view.dart';
import '../widgets/custom_bottom_sheet.dart';
import '../widgets/image_view.dart';

class CreateReviewProvider extends BaseProvider {
  bool _showFb = true;

  bool get showFb => _showFb;

  set showFb(bool value) {
    _showFb = value;
    customNotify();
  }

  bool _showInsta = true;

  bool get showInsta => _showInsta;

  set showInsta(bool value) {
    _showInsta = value;
    customNotify();
  }

  bool _showTikTok = true;

  bool get showTikTok => _showTikTok;

  set showTikTok(bool value) {
    _showTikTok = value;
    customNotify();
  }




  String? docId;

  dynamic _image;

  dynamic get image => _image;

  set image(dynamic value) {
    _image = value;
    customNotify();
  }

  List<BusinessHour> hours = [
    BusinessHour(
      day: "Mon",
      isOpen: true,
      open: const TimeOfDay(hour: 9, minute: 0),
      close: const TimeOfDay(hour: 18, minute: 0),
    ),
    BusinessHour(
      day: "Tue",
      isOpen: true,
      open: const TimeOfDay(hour: 9, minute: 0),
      close: const TimeOfDay(hour: 18, minute: 0),
    ),
    BusinessHour(
      day: "Wed",
      isOpen: true,
      open: const TimeOfDay(hour: 9, minute: 0),
      close: const TimeOfDay(hour: 18, minute: 0),
    ),
    BusinessHour(
      day: "Thu",
      isOpen: true,
      open: const TimeOfDay(hour: 9, minute: 0),
      close: const TimeOfDay(hour: 18, minute: 0),
    ),
    BusinessHour(
      day: "Fri",
      isOpen: true,
      open: const TimeOfDay(hour: 9, minute: 0),
      close: const TimeOfDay(hour: 18, minute: 0),
    ),
    BusinessHour(
      day: "Sat",
      isOpen: true,
      open: const TimeOfDay(hour: 9, minute: 0),
      close: const TimeOfDay(hour: 18, minute: 0),
    ),
    BusinessHour(
      day: "Sun",
      isOpen: true,
      open: const TimeOfDay(hour: 9, minute: 0),
      close: const TimeOfDay(hour: 18, minute: 0),
    ),
  ];

  Future<void> saveCard(
    BuildContext context,
    String businessName,
    String tagline,
    String address,
    String mobile,
    String email,
    String website,
    String fbLink,
    String instaLink,
    String tiktokLink,
    String reviewLink,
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
        'businessName': businessName,
        'tagline': tagline,
        'address': address,
        'mobile': mobile,
        'email': email,
        'website': website,
        'fbLink': fbLink,
        'instaLink': instaLink,
        'tiktokLink': tiktokLink,
        'reviewLink': reviewLink,
        'showFb': _showFb,
        'showInsta': _showInsta,
        'showTikTok': _showTikTok,
        'hours': hours.map((e) => e.toJson()).toList(),
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      DocumentReference<Map<String, dynamic>>? docRef;

      if (docId == null) {
        docRef = await FirestoreService.addData(
          collection: ApiConstants.reviewCollection,
          data: request,
        );
      } else {
        await FirestoreService.updateData(
          collection: ApiConstants.reviewCollection,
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
                    '${AppConfig.webAppUrl}${ApiConstants.reviewCollection}?id=${docRef?.id}',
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
      cropAspectRatioPreset: CropAspectRatioPreset.ratio3x2,
    );
  }
}
