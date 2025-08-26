import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/controller/create_event_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/view/create_event_date_time_form_page.dart';

class CreateNewEventNameFormPage extends StatelessWidget {
  const CreateNewEventNameFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CreateEventController controller = Get.find<CreateEventController>();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Event - Basic Information'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Progress indicator
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 16.0,
              horizontal: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Step 1 of 4: Basic information',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  borderRadius: BorderRadius.circular(10),
                  value: 1 / 4,
                  minHeight: 8,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    ColorConstant.nookBlue,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Image picker and display
                    Obx(
                      () => GestureDetector(
                        onTap: controller.pickImage,
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey),
                            color: Colors.grey[100],
                          ),
                          child:
                              controller.selectedImage.value != null
                                  ? ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.file(
                                      controller.selectedImage.value!,
                                      width: double.infinity,
                                      height: 200,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                  : Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: const [
                                        Icon(
                                          Icons.add_a_photo,
                                          size: 48,
                                          color: Colors.grey,
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                          'Tap to add event image',
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      ],
                                    ),
                                  ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Event Name
                    TextFormField(
                      controller: controller.nameController,
                      decoration: inputDecorationStyle(hintText: "Event Name"),
                      onChanged: controller.setEventName,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter the event name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    // About Event
                    TextFormField(
                      controller: controller.aboutController,
                      decoration: inputDecorationStyle(
                        hintText: "About this event...",
                      ),
                      maxLines: 7,
                      onChanged: controller.setAbout,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter details about the event';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 40),
                    ElevatedButton.icon(
                      style: elevatedButtonstyle,
                      icon: Icon(Icons.arrow_forward),
                      onPressed: () {
                        final isFormValid =
                            formKey.currentState?.validate() ?? false;
                        if (controller.selectedImage.value == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please select an event image.'),
                            ),
                          );
                          return;
                        }
                        if (!isFormValid) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please fill all required fields.'),
                            ),
                          );
                          return;
                        }
                        // If all valid, navigate to next page (placeholder for now)
                        Get.to(() => const CreateEventDateTimeFormPage());
                      },
                      label: Text("Continue"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
