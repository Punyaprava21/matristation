import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:matri_station/ui/formfillup/verification_screen.dart';
import 'package:matri_station/widget/upload_photo_header.dart';
import 'dart:io';

import '../controller/upload_photo_controller.dart';

class UploadPhotoContent extends StatelessWidget {
  final Color primaryColor;
  final Color accentColor;
  final Color textColor;
  final Color secondaryColor;
  final UploadPhotoController controller;

  const UploadPhotoContent({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.textColor,
    required this.secondaryColor,
    required this.controller,
  });

  // Show dialog to choose between Gallery and Camera
  void _showImageSourceDialog(BuildContext context, {String? imageType}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Image Source'),
          content: const Text('Choose where to pick the image from:'),
          actions: [
            TextButton(
              onPressed: () {
                controller.pickImage(context,
                    imageType: imageType, source: ImageSource.gallery);
                Navigator.of(context).pop();
              },
              child: Text(
                'Gallery',
                style: TextStyle(color: primaryColor),
              ),
            ),
            TextButton(
              onPressed: () {
                controller.pickImage(context,
                    imageType: imageType, source: ImageSource.camera);
                Navigator.of(context).pop();
              },
              child: Text(
                'Camera',
                style: TextStyle(color: primaryColor),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with title and counter
            UploadPhotoHeader(
              primaryColor: primaryColor,
              secondaryColor: secondaryColor,
              controller: controller,
            ),

            // Specific Image Upload Boxes
            // Text(
            //   'Required Photos',
            //   style: TextStyle(
            //     fontSize: 20,
            //     fontWeight: FontWeight.w600,
            //     color: textColor,
            //   ),
            // ),
            const SizedBox(height: 10),
            Obx(
              () => Center(
                child: OutlinedButton(
                  onPressed: controller.toggleMore,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: accentColor, width: 2),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: Colors.white,
                  ),
                  child: Text(
                    controller.showMore.value
                        ? 'Hide Additional Photos'
                        : 'More Photos',
                    style: TextStyle(
                      color: accentColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            Obx(
              () => controller.showMore.value
                  ? Column(
                      children: [
                        const SizedBox(height: 20),
                        Text(
                          'Additional Photos (Optional)',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 12),
                        GridView.count(
                          crossAxisCount: 3,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 8,
                          children: List.generate(6, (index) {
                            final additionalImages = controller.selectedImages
                                .where((img) => !controller
                                    .specificImages.value.values
                                    .contains(img))
                                .toList();
                            return _buildAdditionalImageBox(
                                context, index, additionalImages);
                          }),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(height: 20),

            // More Button

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildImageBox(context, 'Front View', 'front'),
                _buildImageBox(context, 'Rear View', 'rear'),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildImageBox(context, 'Side View', 'side'),
                _buildImageBox(context, 'Sitting in Chair', 'sitting'),
              ],
            ),
            // Additional Image Boxes

            const SizedBox(height: 20),

            // Photo Requirements
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: secondaryColor.withOpacity(0.3)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                'Attach Profile Photo (Recommended) 10 Nos\n'
                '(Minimum 4 photos required: Front view, Rear view, Side view, '
                'and Sitting in a chair view)',
                style: TextStyle(
                  fontSize: 14,
                  color: textColor,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Checkbox for Verified Users
            Obx(
              () => CheckboxListTile(
                title: Text(
                  'Allow only verified users to view my photo',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                value: controller.restrictToVerified.value,
                onChanged: controller.toggleRestrictToVerified,
                activeColor: accentColor,
                checkColor: Colors.white,
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: const EdgeInsets.symmetric(horizontal: 0),
              ),
            ),

            // Checkbox for Public Visibility
            Obx(
              () => CheckboxListTile(
                title: const Text(
                  'Private',
                  // style: Colors.black,
                  // fontSize: 16,
                  // fontWeight: FontWeight.w500,
                ),
                value: controller.isPublic.value,
                onChanged: controller.togglePublic,
                activeColor: accentColor,
                checkColor: Colors.white,
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: const EdgeInsets.symmetric(horizontal: 0),
              ),
            ),

            const SizedBox(height: 32),

            // Submit Button
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Get.to(VerificationScreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 120, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                  shadowColor: Colors.grey.withOpacity(0.4),
                ),
                child: const Text(
                  'Submit',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageBox(BuildContext context, String label, String imageType) {
    return Obx(
      () => GestureDetector(
        onTap: () => _showImageSourceDialog(context, imageType: imageType),
        child: Container(
          width: (MediaQuery.of(context).size.width - 60) / 2,
          height: 160,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: secondaryColor, width: 2),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: controller.specificImages.value[imageType] != null
              ? Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        File(controller.specificImages.value[imageType]!.path),
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          debugPrint(
                              'Image load error for $imageType: $error\n$stackTrace');
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.error,
                                    color: Colors.red, size: 40),
                                const SizedBox(height: 8),
                                Text(
                                  'Failed to load',
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: GestureDetector(
                        onTap: () =>
                            controller.removeImage(imageType: imageType),
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(4),
                          child: const Icon(
                            Icons.close,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: primaryColor.withOpacity(0.85),
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(10),
                          ),
                        ),
                        child: Text(
                          label,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_photo_alternate,
                      color: secondaryColor,
                      size: 48,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      label,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildAdditionalImageBox(
      BuildContext context, int index, List<XFile> additionalImages) {
    return GestureDetector(
      onTap: () => _showImageSourceDialog(context),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: secondaryColor, width: 2),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: index < additionalImages.length
            ? Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.file(
                      File(additionalImages[index].path),
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        debugPrint(
                            'Image load error for additional image $index: $error\n$stackTrace');
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.error,
                                  color: Colors.red, size: 40),
                              const SizedBox(height: 8),
                              Text(
                                'Failed to load',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: GestureDetector(
                      onTap: () => controller.removeImage(index: index),
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(4),
                        child: const Icon(
                          Icons.close,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : Icon(
                Icons.add_photo_alternate,
                color: secondaryColor,
                size: 40,
              ),
      ),
    );
  }
}
