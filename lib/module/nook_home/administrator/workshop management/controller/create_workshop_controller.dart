// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/workshop/workshop_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:uuid/uuid.dart';

import '../../../../user/controller/user_profile_controller.dart';

class CreateWorkshopController extends GetxController {
  late final nookDataController = Get.find<NookDataHomeController>();
  late final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  final Rx<File?> selectedImage = Rx<File?>(null);
  final RxString workshopName = ''.obs;
  final RxString about = ''.obs;
  final ImagePicker _picker = ImagePicker();

  // Add TextEditingControllers
  late final TextEditingController nameController;
  late final TextEditingController aboutController;
  late final TextEditingController dateController;
  late final TextEditingController timeController;
  late final TextEditingController placeController;
  final Rx<LatLng?> selectedLatLng = Rx<LatLng?>(null);

  // Additional Information State
  final GlobalKey<FormState> additionalInfoFormKey = GlobalKey<FormState>();

  // Seating Capacity
  final TextEditingController seatingCapacityController =
      TextEditingController();

  // Category
  final RxString selectedCategory = RxString('');
  final List<String> categories = [
    'Conference',
    'Workshop',
    'Seminar',
    'Meetup',
    'Other',
  ];

  // Tags
  final TextEditingController tagController = TextEditingController();
  final RxList<String> tags = <String>[].obs;

  // Ticket Availability
  final RxBool isTicketAvailable = true.obs;

  // Ticket Controllers
  final TextEditingController generalAdmissionTicketController =
      TextEditingController();
  final TextEditingController earlyBirdTicketController =
      TextEditingController();
  final TextEditingController vipTicketController = TextEditingController();

  // Gallery Images for workshop (for GalleryGridView)
  final RxList<File> galleryImages = <File>[].obs;

  Color backgroundColor1 = const Color(0xffEBEBEB);

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    aboutController = TextEditingController();
    dateController = TextEditingController();
    timeController = TextEditingController();
    placeController = TextEditingController();
    // Keep controllers in sync with Rx values
    nameController.addListener(() {
      workshopName.value = nameController.text;
    });
    aboutController.addListener(() {
      about.value = aboutController.text;
    });
  }

  @override
  void onClose() {
    nameController.dispose();
    aboutController.dispose();
    dateController.dispose();
    timeController.dispose();
    placeController.dispose();
    seatingCapacityController.dispose();
    tagController.dispose();
    generalAdmissionTicketController.dispose();
    earlyBirdTicketController.dispose();
    vipTicketController.dispose();
    super.onClose();
  }

  Future<void> pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);
    }
  }

  void setworkshopName(String value) {
    workshopName.value = value;
    nameController.text = value;
  }

  void setAbout(String value) {
    about.value = value;
    aboutController.text = value;
  }

  void clear() {
    selectedImage.value = null;
    workshopName.value = '';
    about.value = '';
    nameController.clear();
    aboutController.clear();
  }

  // Date picker logic
  Future<void> pickDate(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final DateTime today = DateTime.now();
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: DateTime(today.year, today.month, today.day),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      dateController.text =
          "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
    }
  }

  // Time picker logic
  Future<void> pickTime(BuildContext context) async {
    FocusScope.of(context).unfocus();
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      final now = DateTime.now();
      final dt = DateTime(
        now.year,
        now.month,
        now.day,
        pickedTime.hour,
        pickedTime.minute,
      );
      timeController.text = TimeOfDay.fromDateTime(dt).format(context);
    }
  }

  // Set location from map picker
  void setLocation(LatLng? latLng, String? address) {
    selectedLatLng.value = latLng;
    placeController.text = address ?? '';
  }

  void clearVenueInfo() {
    dateController.clear();
    timeController.clear();
    placeController.clear();
    selectedLatLng.value = null;
  }

  void addTag() {
    final tag = tagController.text.trim();
    if (tag.isNotEmpty && !tags.contains(tag) && tags.length < 3) {
      tags.add(tag);
      tagController.clear();
    }
  }

  void removeTag(String tag) {
    tags.remove(tag);
  }

  void setCategory(String? value) {
    if (value != null) selectedCategory.value = value;
  }

  void toggleTicketAvailability(bool value) {
    isTicketAvailable.value = value;
  }

  bool validateAdditionalInfoForm() {
    return additionalInfoFormKey.currentState?.validate() ?? false;
  }

  void addGalleryImage(File image) {
    if (!galleryImages.contains(image) && galleryImages.length < 6) {
      galleryImages.add(image);
    }
  }

  void removeGalleryImageAt(int index) {
    if (index >= 0 && index < galleryImages.length) {
      galleryImages.removeAt(index);
    }
  }

  Future<void> createWorkshop(BuildContext context) async {
    try {
      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      // 1. Upload main workshop image
      String workshopImageUrl = await _uploadImageToFirebase(
        selectedImage.value!,
      );

      // 2. Upload gallery images
      List<String> galleryImageUrls = [];
      for (final file in galleryImages) {
        final url = await _uploadImageToFirebase(file);
        galleryImageUrls.add(url);
      }
      final UserProfileModel userData =
          userProfileController.userProfile.value!;
      // 3. Create workshopModel
      final workshopId = const Uuid().v4();
      final workshop = WorkshopModel(
        workshopLocationLatitude: selectedLatLng.value?.latitude ?? 0,
        workshopLocationLongitude: selectedLatLng.value?.longitude ?? 0,
        workshopID: workshopId,
        workshopName: nameController.text,
        workshopDescription: aboutController.text,
        workshopDate: DateTime.tryParse(dateController.text) ?? DateTime.now(),
        workshopTime: DateTime.tryParse(timeController.text) ?? DateTime.now(),
        workshopLocation: placeController.text,
        workshopOrganizerImageUrl: userData.userImageURL ?? '',
        workshopOrganizerID: userData.userUID ?? " ", // Fill as needed
        workshopOrganizerName:
            '${userData.firstName ?? " "} ${userData.lastName ?? " "}', // Fill as needed
        workshopOrganizerEmail: userData.emailId ?? '', // Fill as needed
        workshopOrganizerPhone: userData.phoneNumber ?? '', // Fill as needed
        workshopManagerID:
            nookDataController.nookModel.value?.manager.first ??
            '', // Fill as needed
        workshopManagerName: '', // Fill as needed
        workshopManagerEmail: '', // Fill as needed
        workshopManagerPhone: '', // Fill as needed
        nookName: nookDataController.nookModel.value?.nookName ?? '',
        nookID: nookDataController.nookModel.value?.docID ?? '',
        workshopImageUrl: workshopImageUrl,
        isActive: true,
        workshopWithTicket: isTicketAvailable.value,
        participantList: const [],
        vipTicketPrice: vipTicketController.text,
        regularTicketPrice: generalAdmissionTicketController.text,
        earlyBirdTicketPrice: earlyBirdTicketController.text,
        additionalImageUrl: galleryImageUrls,
        totalSeatingCapacity: seatingCapacityController.text,
        workshopCategory: categories.isNotEmpty ? categories.first : '',
        workshopTags: tags.toList(),
      );

      // 4. Upload to Firestore
      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookDataController.nookModel.value?.docID)
          .collection("workshops")
          .doc(workshopId)
          .set(workshop.toMap());

      Navigator.of(context, rootNavigator: true).pop(); // Close loading dialog
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Workshop created successfully!')),
      );
      // Optionally: Navigate away or reset form
      Fluttertoast.showToast(msg: "workshop Created sucessfully");
      Get.close(4);
    } catch (e) {
      Navigator.of(context, rootNavigator: true).pop(); // Close loading dialog
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to create Workshop: \\${e.toString()}')),
      );
    }
  }

  Future<String> _uploadImageToFirebase(File image) async {
    final fileName = const Uuid().v4();
    final ref = FirebaseStorage.instance.ref().child('workshop/$fileName.jpg');
    final uploadTask = await ref.putFile(image);
    return await uploadTask.ref.getDownloadURL();
  }
}
