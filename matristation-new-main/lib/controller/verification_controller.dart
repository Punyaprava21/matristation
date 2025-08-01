import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:matri_station/ui/subscription/subscription_plan_screen.dart';

class VerificationController extends GetxController {
  // Observable variables
  var selectedDocumentType = 'Aadhaar'.obs;
  var documentNumber = ''.obs;
  var isVerifying = false.obs;
  var needVerifiedBadge = true.obs;
  var documentError = ''.obs;

  // New observable for Aadhaar photo
  var aadhaarPhotoPath = Rx<String?>(null);

  // Document types
  final List<Map<String, dynamic>> documentTypes = [
    {
      'name': 'Aadhaar',
      'icon': Icons.credit_card,
      'placeholder': 'Enter 12-digit Aadhaar number',
      'maxLength': 14, // Including spaces
      'pattern': r'^\d{4}\s\d{4}\s\d{4}$',
      'formatter': 'aadhaar',
    },
    {
      'name': 'PAN',
      'icon': Icons.account_balance_wallet,
      'placeholder': 'Enter 10-character PAN number',
      'maxLength': 10,
      'pattern': r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$',
      'formatter': 'pan',
    },
    {
      'name': 'Passport',
      'icon': Icons.flight_takeoff,
      'placeholder': 'Enter 8-character passport number',
      'maxLength': 8,
      'pattern': r'^[A-Z]{1}[0-9]{7}$',
      'formatter': 'passport',
    },
    {
      'name': 'Voter ID',
      'icon': Icons.how_to_vote,
      'placeholder': 'Enter 10-character Voter ID',
      'maxLength': 10,
      'pattern': r'^[A-Z]{3}[0-9]{7}$',
      'formatter': 'voter',
    },
  ];

  // Text editing controller
  final TextEditingController documentController = TextEditingController();

  // Image picker instance
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    documentController.addListener(_onDocumentChanged);
  }

  @override
  void onClose() {
    documentController.dispose();
    super.onClose();
  }

  void _onDocumentChanged() {
    documentNumber.value = documentController.text;
    documentError.value = '';
  }

  // Change document type
  void changeDocumentType(String type) {
    selectedDocumentType.value = type;
    documentController.clear();
    documentError.value = '';
    if (type != 'Aadhaar') {
      aadhaarPhotoPath.value = null; // Clear photo if not Aadhaar
    }
  }

  // Get current document type info
  Map<String, dynamic> get currentDocumentType {
    return documentTypes.firstWhere(
          (doc) => doc['name'] == selectedDocumentType.value,
      orElse: () => documentTypes[0],
    );
  }

  // Format document number based on type
  String formatDocumentNumber(String value, String formatter) {
    switch (formatter) {
      case 'aadhaar':
        // Format as XXXX XXXX XXXX
        String digits = value.replaceAll(RegExp(r'\D'), '');
        if (digits.length <= 4) return digits;
        if (digits.length <= 8) return '${digits.substring(0, 4)} ${digits.substring(4)}';
        return '${digits.substring(0, 4)} ${digits.substring(4, 8)} ${digits.substring(8, 12)}';

      case 'pan':
        // Convert to uppercase
        return value.toUpperCase();

      case 'passport':
        // Convert to uppercase
        return value.toUpperCase();

      case 'voter':
        // Convert to uppercase
        return value.toUpperCase();

      default:
        return value;
    }
  }

  // Validate document number and Aadhaar photo
  bool validateDocumentNumber() {
    String pattern = currentDocumentType['pattern'];
    RegExp regex = RegExp(pattern);

    if (documentNumber.value.isEmpty) {
      documentError.value = 'Document number is required';
      return false;
    }

    if (!regex.hasMatch(documentNumber.value)) {
      switch (selectedDocumentType.value) {
        case 'Aadhaar':
          documentError.value = 'Invalid Aadhaar format (XXXX XXXX XXXX)';
          break;
        case 'PAN':
          documentError.value = 'Invalid PAN format (ABCDE1234F)';
          break;
        case 'Passport':
          documentError.value = 'Invalid Passport format (A1234567)';
          break;
        case 'Voter ID':
          documentError.value = 'Invalid Voter ID format (ABC1234567)';
          break;
        default:
          documentError.value = 'Invalid document format';
      }
      return false;
    }

    if (selectedDocumentType.value == 'Aadhaar' && aadhaarPhotoPath.value == null) {
      documentError.value = 'Aadhaar photo is required';
      return false;
    }

    documentError.value = '';
    return true;
  }

  // Toggle verified badge requirement
  void toggleVerifiedBadge(bool value) {
    needVerifiedBadge.value = value;
  }

  // Pick Aadhaar photo with camera or gallery option
  Future<void> pickAadhaarPhoto() async {
    Get.defaultDialog(
      title: 'Select Image Source',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt, color: Color(0xFF2196F3)),
            title: const Text('Take Photo'),
            onTap: () async {
              Get.back(); // Close dialog
              final XFile? image = await _picker.pickImage(source: ImageSource.camera);
              if (image != null) {
                aadhaarPhotoPath.value = image.path;
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library, color: Color(0xFF2196F3)),
            title: Text('Choose from Gallery'),
            onTap: () async {
              Get.back(); // Close dialog
              final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
              if (image != null) {
                aadhaarPhotoPath.value = image.path;
              }
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }

  // Submit verification with photo
  Future<void> submitVerification() async {
    if (!validateDocumentNumber()) {
      return;
    }

    try {
      isVerifying.value = true;

      // Simulate API call with photo
      await Future.delayed(Duration(seconds: 2));

      // TODO: Implement actual API call
      // Example payload (convert image to base64 or multipart form data)
      // await ApiService.submitVerification({
      //   'document_type': selectedDocumentType.value,
      //   'document_number': documentNumber.value,
      //   'aadhaar_photo': await MultipartFile.fromFile(aadhaarPhotoPath.value!, filename: 'aadhaar.jpg'),
      //   'need_verified_badge': needVerifiedBadge.value,
      // });

      Get.snackbar(
        'Success',
        'Verification submitted successfully. You will be notified once verified.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.withOpacity(0.8),
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );

      // Navigate to next screen or back
      Get.back();

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to submit verification: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isVerifying.value = false;
    }
  }

  // Skip verification
  void skipVerification() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Skip Verification?',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Verification helps build trust and increases your profile visibility. Are you sure you want to skip?',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: Colors.grey[600],
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back(); // Close dialog
              Get.to(() => SubscriptionScreen()); // Go back to previous screen
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Skip',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}