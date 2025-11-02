import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sales_tracker/controllers/leadController.dart';
import 'package:sales_tracker/models/lead.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePageHelper {
  void showForm(
    BuildContext context,
    LeadController controller, {
    int? editIndex,
    Lead? lead,
  }) {
    final _formKey = GlobalKey<FormState>();
    final custNameController = TextEditingController(
      text: lead?.custName ?? '',
    );
    final custNumberController = TextEditingController(
      text: lead?.custNumber?.toString() ?? '',
    );
    final leadIdController = TextEditingController(
      text: lead?.leadId?.toString() ?? '',
    );
    final commentController = TextEditingController(
      text: lead?.comments.isNotEmpty == true ? lead!.comments.last.text : '',
    );
    String label = lead?.label ?? 'Interested';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  editIndex == null ? 'Add New Lead' : 'Edit Lead',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextFormField(
                  controller: custNameController,
                  decoration: InputDecoration(labelText: 'Customer Name'),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Required' : null,
                ),
                TextFormField(
                  controller: custNumberController,
                  decoration: InputDecoration(labelText: 'Customer Number'),
                  keyboardType: TextInputType.number,
                  maxLength: 10,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Required';
                    if (value.length != 10) return 'Must be 10 digits';
                    if (int.tryParse(value) == null) return 'Invalid number';
                    return null;
                  },
                ),
                TextFormField(
                  controller: leadIdController,
                  decoration: InputDecoration(labelText: 'Lead ID'),
                  keyboardType: TextInputType.number,
                  maxLength: 9,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Required';
                    if (value.length != 9) return 'Must be 9 digits';
                    if (int.tryParse(value) == null) return 'Invalid number';
                    return null;
                  },
                ),
                DropdownButtonFormField<String>(
                  value: label,
                  items: [
                    DropdownMenuItem(
                      child: Text('Interested'),
                      value: 'Interested',
                    ),
                    DropdownMenuItem(child: Text('Booked'), value: 'Booked'),
                    DropdownMenuItem(child: Text('FOS'), value: 'FOS'),
                    DropdownMenuItem(
                      child: Text('Referral'),
                      value: 'Referral',
                    ),
                  ],
                  onChanged: (val) {
                    label = val!;
                  },
                  decoration: InputDecoration(labelText: 'Label'),
                ),
                TextFormField(
                  controller: commentController,
                  decoration: InputDecoration(labelText: 'Comment'),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (editIndex == null) {
                        controller.addLead(
                          custNameController.text,
                          int.parse(custNumberController.text),
                          int.parse(leadIdController.text),
                          label,
                          DateFormat(
                            'yyyy-MM-dd HH:mm:ss',
                          ).format(DateTime.now()),
                          commentController.text,
                        );
                      } else {
                        controller.leads[editIndex!] = controller
                            .leads[editIndex!]
                            .copyWith(
                              custName: custNameController.text,
                              custNumber: int.parse(custNumberController.text),
                              leadId: int.parse(leadIdController.text),
                              label: label,
                              comment: commentController.text,
                            );
                        controller.saveLeads();
                        controller.leads.refresh();
                      }
                      Navigator.pop(context);
                    }
                  },
                  child: Text(editIndex == null ? 'Add Lead' : 'Update Lead'),
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Lead> filterLeads(List<Lead> leads, String selectedLabel) {
    return selectedLabel == 'All'
        ? leads
        : leads.where((lead) => lead.label == selectedLabel).toList();
  }

  Color getCardColor(String label) {
    switch (label) {
      case 'Booked':
        return Colors.green.shade100;
      case 'Interested':
        return Colors.blue.shade100;
      case 'FOS':
        return Colors.orange.shade100;
      default:
        return Colors.purple.shade100;
    }
  }

  void showLeadOptions(
    BuildContext context,
    LeadController controller,
    Lead lead,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Wrap(
        children: [
          ListTile(
            leading: Icon(Icons.edit),
            title: Text('Edit'),
            onTap: () {
              Navigator.pop(context);
              showForm(
                context,
                controller,
                editIndex: controller.leads.indexOf(lead),
                lead: lead,
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.delete),
            title: Text('Delete'),
            onTap: () async {
              Navigator.pop(context);
              controller.leads.removeAt(controller.leads.indexOf(lead));
              controller.saveLeads();
              controller.leads.refresh();
            },
          ),
        ],
      ),
    );
  }

  void callLead(BuildContext context, Lead lead) async {
    final Uri telUri = Uri(scheme: 'tel', path: "+91${lead.custNumber}");
    if (await canLaunchUrl(telUri)) {
      await launchUrl(telUri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Cannot launch dialer')));
    }
  }

  void whatsappLead(BuildContext context, Lead lead) async {
    final phone = lead.custNumber.toString();
    final message = Uri.encodeComponent("Hello");
    final Uri whatsappUri = Uri.parse(
      "https://api.whatsapp.com/send?phone=91$phone&text=$message",
    );
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('WhatsApp is not installed on this device.')),
      );
    }
  }
}
