import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:path/path.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;

class ImagePickerService {
  static final ImagePicker _picker = ImagePicker();

  /// Bottom sheet picker
  static Future<void> showPicker({
    required BuildContext context,
    required Function(File file) onImagePicked,
    required CropStyle cropStyle,
    required CropAspectRatioPreset cropAspectRatioPreset,
  }) async {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () async {
                  Navigator.pop(context);
                  _pickFromGallery(context, onImagePicked, cropStyle, cropAspectRatioPreset);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () async {
                  Navigator.pop(context);
                  _pickFromCamera(context, onImagePicked, cropStyle, cropAspectRatioPreset);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  /// Gallery
  static Future<void> _pickFromGallery(
    BuildContext context,
    Function(File file) onImagePicked,
    CropStyle cropStyle,
    CropAspectRatioPreset cropAspectRatioPreset,
  ) async {
    final image = await _picker.pickImage(
      source: ImageSource.gallery,
      maxHeight: 1080,
      maxWidth: 1080,
      imageQuality: 90,
    );

    if (image != null) {
      _cropImage(
        context,
        image.path,
        onImagePicked,
        cropStyle,
        cropAspectRatioPreset,
      );
    }
  }

  /// Camera
  static Future<void> _pickFromCamera(
    BuildContext context,
    Function(File file) onImagePicked,
    CropStyle cropStyle,
    CropAspectRatioPreset cropAspectRatioPreset,
  ) async {
    final image = await _picker.pickImage(
      source: ImageSource.camera,
      maxHeight: 1080,
      maxWidth: 1080,
      imageQuality: 90,
    );

    if (image != null) {
      _cropImage(
        context,
        image.path,
        onImagePicked,
        cropStyle,
        cropAspectRatioPreset,
      );
    }
  }

  /// Crop Image
  static Future<void> _cropImage(
    BuildContext context,
    String filePath,
    Function(File file) onImagePicked,
    CropStyle cropStyle,
    CropAspectRatioPreset cropAspectRatioPreset,
  ) async {
    final croppedImage = await ImageCropper().cropImage(
      sourcePath: filePath,
      compressQuality: 90,
      uiSettings: [
        AndroidUiSettings(
          cropStyle: cropStyle,
          aspectRatioPresets: [cropAspectRatioPreset],
          toolbarTitle: 'Crop Image',
          toolbarColor: Theme.of(context).primaryColor,
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: true,
          initAspectRatio: cropAspectRatioPreset,
        ),
        IOSUiSettings(
          cropStyle: cropStyle,
          minimumAspectRatio: 1.0,
          aspectRatioPresets: [cropAspectRatioPreset],
          aspectRatioLockEnabled: true,
        ),
      ],
    );

    if (croppedImage != null) {
      final file = File(croppedImage.path);
      onImagePicked(file);
    }
  }

  /// Firebase upload
  static Future<String?> uploadImage(File file) async {
    try {
      final fileName = basename(file.path);

      final ref = firebase_storage.FirebaseStorage.instance.ref(
        'photos/$fileName',
      );

      await ref.putFile(file);
      return await ref.getDownloadURL();
    } on firebase_storage.FirebaseException catch (e) {
      debugPrint(e.message);
      return null;
    }
  }
}
