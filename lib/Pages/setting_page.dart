import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_tracker/controllers/setting_controller.dart';
import '../Widgets/textWidget.dart';

class SettingsPage extends StatelessWidget {
  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TextWidget(text: 'Lead Settings')),
      body: Obx(() {
        final settings = controller.settings.value;
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Mandatory Lead ID toggle
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    text: 'Is Lead ID Mandatory?',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  Switch(
                    value: settings.isLeadIdMandatory,
                    onChanged: controller.toggleMandatory,
                  ),
                ],
              ),
              SizedBox(height: 20),

              /// Max digits slider
              TextWidget(
                text:
                    'Maximum Lead ID Digits: ${settings.maxLeadIdDigits.toString()}',
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              Slider(
                value: settings.maxLeadIdDigits.toDouble(),
                min: 1,
                max: 9,
                divisions: 8,
                label: settings.maxLeadIdDigits.toString(),
                onChanged: (value) {
                  controller.setMaxDigits(value.toInt());
                },
              ),
              SizedBox(height: 20),

              Center(
                child: ElevatedButton.icon(
                  onPressed: () => Get.back(),
                  icon: Icon(Icons.check),
                  label: Text('Save & Back'),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
