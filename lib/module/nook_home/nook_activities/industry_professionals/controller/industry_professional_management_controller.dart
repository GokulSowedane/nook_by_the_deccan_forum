import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

import '../../../../../data/models/industry_professional/industry_professional_model.dart';

class IndustryProfessionalManagementController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final UserProfileController _userProfileController =
      Get.find<UserProfileController>();
  // Observable variables
  final RxList<IndustryProfessionalModel> professionals =
      <IndustryProfessionalModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  // Current nook ID
  final String nookId;

  IndustryProfessionalManagementController({required this.nookId}) {
    print(
      'IndustryProfessionalManagementController initialized with nookId: $nookId',
    );
  }

  @override
  void onInit() {
    super.onInit();
    print('IndustryProfessionalManagementController onInit called');
    fetchIndustryProfessionals();
  }

  // Fetch all industry professionals for the current nook
  Future<void> fetchIndustryProfessionals() async {
    try {
      print('Fetching industry professionals for nookId: $nookId');
      isLoading.value = true;
      error.value = '';
      print(nookId);
      print(_userProfileController.userProfile..value!.userUID);
      // Query Firestore for industry professionals
      final QuerySnapshot querySnapshot =
          await _firestore
              .collection('nook')
              .doc(nookId)
              .collection('industry Professionals')
              .where(
                "id",
                isEqualTo: _userProfileController.userProfile.value!.userUID,
              )
              .get();

      print('Found ${querySnapshot.docs.length} professionals');

      // Convert query results to IndustryProfessionalModel objects
      final List<IndustryProfessionalModel> fetchedProfessionals =
          querySnapshot.docs
              .map((doc) {
                try {
                  print('Processing document ${doc.id}');
                  final data = doc.data() as Map<String, dynamic>;
                  print('Document data: $data');
                  return IndustryProfessionalModel.fromJson({
                    'id': doc.id,
                    ...data,
                  });
                } catch (e) {
                  print('Error parsing professional document ${doc.id}: $e');
                  return null;
                }
              })
              .whereType<IndustryProfessionalModel>()
              .toList();

      print('Successfully parsed ${fetchedProfessionals.length} professionals');
      professionals.value = fetchedProfessionals;
    } catch (e) {
      error.value = 'Failed to fetch industry professionals: ${e.toString()}';
      print('Error fetching professionals: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Refresh the professionals list
  Future<void> refreshProfessionals() async {
    await fetchIndustryProfessionals();
  }

  // Get a single professional by ID
  Future<IndustryProfessionalModel?> getProfessionalById(
    String professionalId,
  ) async {
    try {
      final DocumentSnapshot doc =
          await _firestore
              .collection('nook')
              .doc(nookId)
              .collection('industry_professionals')
              .doc(professionalId)
              .get();

      if (doc.exists) {
        return IndustryProfessionalModel.fromJson({
          'id': doc.id,
          ...doc.data() as Map<String, dynamic>,
        });
      }
      return null;
    } catch (e) {
      error.value = 'Failed to fetch professional: ${e.toString()}';
      return null;
    }
  }
}
