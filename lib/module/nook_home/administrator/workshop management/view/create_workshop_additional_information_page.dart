import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/controller/create_workshop_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/view/create_workshop_final_page.dart';

import '../../../../../core/constants/colors.dart';

class CreateWorkshopAdditionalInformationPage extends StatelessWidget {
  const CreateWorkshopAdditionalInformationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CreateWorkshopController controller =
        Get.find<CreateWorkshopController>();
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create workshop - Additional information'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 16.0,
              horizontal: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Step 3 of 4: Additional information',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  borderRadius: BorderRadius.circular(10),
                  value: 3 / 4,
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
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: controller.additionalInfoFormKey,
                child: ListView(
                  children: [
                    TextFormField(
                      controller: controller.seatingCapacityController,
                      keyboardType: TextInputType.number,
                      decoration: inputDecorationStyle(
                        hintText: "Seating capacity",
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the seating capacity';
                        }
                        if (int.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    Obx(
                      () => DropdownButtonFormField<String>(
                        dropdownColor: Colors.white,
                        value:
                            controller.selectedCategory.value.isEmpty
                                ? null
                                : controller.selectedCategory.value,
                        decoration: inputDecorationStyle(
                          hintText: "Select a category",
                        ),
                        items:
                            controller.categories
                                .map(
                                  (category) => DropdownMenuItem(
                                    value: category,
                                    child: Text(category),
                                  ),
                                )
                                .toList(),
                        onChanged: controller.setCategory,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select a category';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: controller.tagController,
                      decoration: InputDecoration(
                        suffixIcon: IconButton(
                          icon: Icon(Icons.add),
                          onPressed: controller.addTag,
                        ),
                        hintText: "Provide some tags(upto 3)",
                        filled: true,
                        fillColor: Colors.white,
                        errorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            width: 0.5,
                            color: Colors.red,
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            width: 2,
                            color: Color(0xFFf4f4f4),
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            width: 2,
                            color: Color(0xFFf4f4f4),
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        border: OutlineInputBorder(
                          borderSide: const BorderSide(
                            width: 2,
                            color: Color(0xFFf4f4f4),
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),

                      onFieldSubmitted: (_) {
                        if (controller.tags.length < 3) controller.addTag();
                      },
                      enabled: controller.tags.length < 3,
                      validator: (value) {
                        if (controller.tags.isEmpty) {
                          return 'Please enter the some tags';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    Obx(
                      () =>
                          controller.tags.isNotEmpty
                              ? Wrap(
                                spacing: 8.0,
                                children:
                                    controller.tags
                                        .map(
                                          (tag) => Chip(
                                            backgroundColor: Colors.white,
                                            label: Text(tag),
                                            onDeleted:
                                                () => controller.removeTag(tag),
                                          ),
                                        )
                                        .toList(),
                              )
                              : SizedBox(),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      "Do you want to provide tickets for your workshop?",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Obx(
                      () => SizedBox(
                        width: size.width,
                        height: 160,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            GestureDetector(
                              onTap:
                                  () =>
                                      controller.toggleTicketAvailability(true),
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15.0),
                                ),
                                color:
                                    controller.isTicketAvailable.value
                                        ? ColorConstant.nookBlue
                                        : controller.backgroundColor1,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 20.0,
                                    bottom: 40,
                                    left: 20,
                                    right: 20,
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Workshop with tickets",
                                        style: TextStyle(
                                          color:
                                              controller.isTicketAvailable.value
                                                  ? Colors.white
                                                  : Colors.black,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      Icon(
                                        Iconsax.ticket,
                                        size: 51,
                                        color:
                                            controller.isTicketAvailable.value
                                                ? Colors.white
                                                : Colors.black,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap:
                                  () => controller.toggleTicketAvailability(
                                    false,
                                  ),
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15.0),
                                ),
                                color:
                                    !controller.isTicketAvailable.value
                                        ? ColorConstant.nookBlue
                                        : controller.backgroundColor1,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 20.0,
                                    bottom: 40,
                                    left: 15,
                                    right: 15,
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        "Workshop without tickets",
                                        style: TextStyle(
                                          color:
                                              !controller
                                                      .isTicketAvailable
                                                      .value
                                                  ? Colors.white
                                                  : Colors.black,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      Icon(
                                        Iconsax.ticket_expired,
                                        size: 51,
                                        color:
                                            !controller.isTicketAvailable.value
                                                ? Colors.white
                                                : Colors.black,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Obx(
                      () =>
                          controller.isTicketAvailable.value
                              ? const Text(
                                "Add the tickets for your workshop",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                              : const SizedBox(),
                    ),
                    Obx(
                      () =>
                          controller.isTicketAvailable.value
                              ? Column(
                                children: [
                                  SingleTicketWidget(
                                    controller:
                                        controller.earlyBirdTicketController,
                                    ticketType: "Early Bird",
                                  ),
                                  SingleTicketWidget(
                                    controller:
                                        controller
                                            .generalAdmissionTicketController,
                                    ticketType: "Regular",
                                  ),

                                  SingleTicketWidget(
                                    controller: controller.vipTicketController,
                                    ticketType: "VIP",
                                  ),
                                ],
                              )
                              : const SizedBox(),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(height: 40),
                    ElevatedButton.icon(
                      style: elevatedButtonstyle,
                      icon: Icon(Icons.arrow_forward),
                      onPressed: () {
                        final isFormValid =
                            controller.validateAdditionalInfoForm();
                        if (!isFormValid) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please fill all required fields.'),
                            ),
                          );
                          return;
                        }
                        Get.to(() => const CreateWorkshopFinalPage());
                      },
                      label: Text("Continue"),
                    ),
                    const SizedBox(height: 20),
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

// ignore: must_be_immutable
class SingleTicketWidget extends StatelessWidget {
  String ticketType;
  final TextEditingController controller;

  SingleTicketWidget({
    super.key,
    required this.controller,
    required this.ticketType,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.only(top: 10.0, bottom: 15),
            child: TextFormField(
              readOnly: true,
              decoration: InputDecoration(
                hintText: ticketType,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(width: 0.5, color: Colors.grey),
                  borderRadius: BorderRadius.circular(15.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(width: 0.5, color: Colors.grey),
                  borderRadius: BorderRadius.circular(15.0),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10), // Add some spacing between the two fields
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.only(top: 10.0, bottom: 15),
            child: TextFormField(
              validator: (value) {
                if (value!.isEmpty) {
                  return "Please provide ticket price";
                }
                return null;
              },
              controller: controller,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                FilteringTextInputFormatter.deny(
                  RegExp(r'^0+'), //users can't type 0 at 1st position
                ),
                LengthLimitingTextInputFormatter(20),
              ],
              decoration: InputDecoration(
                // hintText: "£",
                prefixIcon: const Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Text("£"),
                ),
                border: OutlineInputBorder(
                  // borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(15),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(width: 0.5, color: Colors.grey),
                  borderRadius: BorderRadius.circular(15.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(width: 0.5, color: Colors.grey),
                  borderRadius: BorderRadius.circular(15.0),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
