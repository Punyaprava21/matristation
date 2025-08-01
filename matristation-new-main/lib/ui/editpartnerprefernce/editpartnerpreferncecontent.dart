import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/editpartnerprefernce_controller.dart';

class EditPartnerPreferenceContent extends StatelessWidget {
  final Color primaryColor;
  final Color accentColor;
  final Color textColor;
  final Color secondaryColor;
  final EditPartnerPreferenceController controller;

  const EditPartnerPreferenceContent({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.textColor,
    required this.secondaryColor,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(10.0),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 60,
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Min Age',
                        labelStyle: TextStyle(color: textColor),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: accentColor),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                      ),
                      style: TextStyle(color: textColor),
                      keyboardType: TextInputType.number,
                      initialValue: '18',
                      validator: controller.validateField,
                      onChanged: controller.updateMinAge,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SizedBox(
                    height: 60,
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Max Age',
                        labelStyle: TextStyle(color: textColor),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: accentColor),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                      ),
                      style: TextStyle(color: textColor),
                      keyboardType: TextInputType.number,
                      initialValue: '60',
                      validator: controller.validateField,
                      onChanged: controller.updateMaxAge,
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 16),
            Obx(
              () => DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'Gender',
                  labelStyle: TextStyle(color: textColor),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: accentColor),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                value: controller.gender.value.isNotEmpty
                    ? controller.gender.value
                    : null,
                items: controller.genders.map((gender) {
                  return DropdownMenuItem<String>(
                    value: gender,
                    child: Text(gender, style: TextStyle(color: textColor)),
                  );
                }).toList(),
                onChanged: (value) => controller.updateGender(value ?? ''),
                dropdownColor: Colors.white,
                icon: Icon(Icons.arrow_drop_down, color: secondaryColor),
                validator: controller.validateField,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Location',
                labelStyle: TextStyle(color: textColor),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: accentColor),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              style: TextStyle(color: textColor),
              validator: controller.validateField,
              onChanged: controller.updateLocation,
            ),
            const SizedBox(height: 16),
            Obx(
              () => DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'Marital Status',
                  labelStyle: TextStyle(color: textColor),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: accentColor),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                value: controller.maritalStatus.value.isNotEmpty
                    ? controller.maritalStatus.value
                    : null,
                items: controller.maritalStatuses.map((status) {
                  return DropdownMenuItem<String>(
                    value: status,
                    child: Text(status, style: TextStyle(color: textColor)),
                  );
                }).toList(),
                onChanged: (value) =>
                    controller.updateMaritalStatus(value ?? ''),
                dropdownColor: Colors.white,
                icon: Icon(Icons.arrow_drop_down, color: secondaryColor),
                validator: controller.validateField,
              ),
            ),
            const SizedBox(height: 20),
            Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 13, right: 13),
                    child: Text(
                      'Height Range: ${controller.minHeight.value.toStringAsFixed(0)} - ${controller.maxHeight.value.toStringAsFixed(0)} cm',
                      style: TextStyle(fontSize: 15, color: textColor),
                    ),
                  ),
                  RangeSlider(
                    values: RangeValues(
                        controller.minHeight.value, controller.maxHeight.value),
                    min: 100.0,
                    max: 250.0,
                    activeColor: accentColor,
                    inactiveColor: secondaryColor,
                    onChanged: (values) {
                      controller.updateHeightRange(values.start, values.end);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: controller.savePreferences,
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 5,
                ),
                child: const Text(
                  'Save Preferences',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
