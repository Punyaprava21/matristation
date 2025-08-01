import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class UploadPhotoController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  final RxList<XFile> selectedImages = <XFile>[].obs;
  final RxBool restrictToVerified = false.obs;
  final RxBool isPublic = false.obs;
  final RxBool showMore = false.obs;
  final Rx<Map<String, XFile?>> specificImages = Rx<Map<String, XFile?>>({
    'front': null,
    'rear': null,
    'side': null,
    'sitting': null,
  });

  Future<void> pickImage(BuildContext context, {String? imageType, required ImageSource source}) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No image selected')),
        );
        return;
      }

      // Validate image file
      final File file = File(image.path);
      if (!await file.exists() || await file.length() == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid or inaccessible image file')),
        );
        return;
      }

      if (imageType != null && specificImages.value.containsKey(imageType)) {
        // Update specific images
        final updatedMap = Map<String, XFile?>.from(specificImages.value);
        if (updatedMap[imageType] != null) {
          selectedImages.removeWhere((x) => x.path == updatedMap[imageType]!.path);
        }
        updatedMap[imageType] = image;
        specificImages.value = updatedMap;

        if (!selectedImages.any((x) => x.path == image.path)) {
          selectedImages.add(image);
        }
      } else {
        // Handle additional images
        if (selectedImages.length < 10) {
          if (!selectedImages.any((x) => x.path == image.path)) {
            selectedImages.add(image);
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Maximum 10 images allowed')),
          );
        }
      }

      // Refresh reactive variables
      specificImages.refresh();
      selectedImages.refresh();
    } catch (e, stackTrace) {
      debugPrint('Error picking image: $e\n$stackTrace');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick image: $e')),
      );
    }
  }

  void removeImage({String? imageType, int? index}) {
    if (imageType != null && specificImages.value.containsKey(imageType)) {
      final updatedMap = Map<String, XFile?>.from(specificImages.value);
      if (updatedMap[imageType] != null) {
        selectedImages
            .removeWhere((x) => x.path == updatedMap[imageType]!.path);
        updatedMap[imageType] = null;
        specificImages.value = updatedMap;
        specificImages.refresh();
      }
    } else if (index != null && index >= 0 && index < selectedImages.length) {
      selectedImages.removeAt(index);
      selectedImages.refresh();
    }
  }

  void toggleRestrictToVerified(bool? value) {
    restrictToVerified.value = value ?? false;
  }

  void togglePublic(bool? value) {
    isPublic.value = value ?? false;
  }

  void toggleMore() {
    showMore.value = !showMore.value;
  }

  void handleSubmit(BuildContext context) {
    if (specificImages.value['front'] == null ||
        specificImages.value['rear'] == null ||
        specificImages.value['side'] == null ||
        specificImages.value['sitting'] == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text(
                'Please upload all required images (Front, Rear, Side, Sitting)')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Center(
            child: Text(
              'Photos submitted successfully',
              style: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            )),
        backgroundColor: Colors.green,
      ),
    );
  }
}