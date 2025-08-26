import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/controller/create_workshop_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/view/create_workshop_additional_information_page.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/style.dart';
import 'select_workshop_location_map_page.dart';

class CreateWorkshopDateTimeFormPage extends StatelessWidget {
  const CreateWorkshopDateTimeFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CreateWorkshopController controller =
        Get.find<CreateWorkshopController>();
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create workshop - Venue information'),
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
                  'Step 2 of 4: Venue information',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  borderRadius: BorderRadius.circular(10),
                  value: 2 / 4,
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
                    const SizedBox(height: 24),
                    // Event date
                    TextFormField(
                      controller: controller.dateController,
                      readOnly: true,
                      decoration: inputDecorationStyle(
                        hintText: "Date of workshop",
                      ).copyWith(
                        suffixIcon: IconButton(
                          icon: Icon(Icons.calendar_today),
                          onPressed: () async {
                            await controller.pickDate(context);
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter the date of workshop';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    // Event time
                    TextFormField(
                      controller: controller.timeController,
                      readOnly: true,
                      decoration: inputDecorationStyle(
                        hintText: "Select time of workshop...",
                      ).copyWith(
                        suffixIcon: IconButton(
                          icon: Icon(Icons.access_time),
                          onPressed: () async {
                            await controller.pickTime(context);
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please provide time of the workshop';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    // Place field
                    TextFormField(
                      controller: controller.placeController,
                      readOnly: true,
                      decoration: inputDecorationStyle(
                        hintText: "Select workshop location...",
                      ).copyWith(
                        suffixIcon: IconButton(
                          icon: Icon(Icons.location_on),
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => SelectLocationMapPage(
                                      initialLocation:
                                          controller.selectedLatLng.value,
                                    ),
                              ),
                            );
                            if (result is Map<String, dynamic>) {
                              controller.setLocation(
                                result['latLng'] as LatLng?,
                                result['address'] as String? ?? '',
                              );
                            }
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please select the workshop location';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    // Map preview
                    Obx(
                      () =>
                          controller.selectedLatLng.value != null
                              ? SizedBox(
                                height: 200,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: GoogleMap(
                                    initialCameraPosition: CameraPosition(
                                      target: controller.selectedLatLng.value!,
                                      zoom: 15,
                                    ),
                                    markers: {
                                      Marker(
                                        markerId: MarkerId('selected-location'),
                                        position:
                                            controller.selectedLatLng.value!,
                                      ),
                                    },
                                    liteModeEnabled: true,
                                    zoomControlsEnabled: false,
                                    myLocationButtonEnabled: false,
                                  ),
                                ),
                              )
                              : Container(
                                height: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.grey),
                                  color: Colors.grey[100],
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(
                                        Icons.pin_drop_sharp,
                                        size: 48,
                                        color: Colors.grey,
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        'location preview not available. select the event location',
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                    ),
                    SizedBox(height: 40),
                    ElevatedButton.icon(
                      style: elevatedButtonstyle,
                      icon: Icon(Icons.arrow_forward),
                      onPressed: () {
                        final isFormValid =
                            formKey.currentState?.validate() ?? false;

                        if (!isFormValid) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please fill all required fields.'),
                            ),
                          );
                          return;
                        }

                        Get.to(
                          () => const CreateWorkshopAdditionalInformationPage(),
                        );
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
