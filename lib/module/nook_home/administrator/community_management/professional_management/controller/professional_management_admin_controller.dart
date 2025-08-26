import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/industry_professional/industry_professional_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';

class ProfessionalManagementAdminController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final NookDataHomeController _nookDataController =
      Get.find<NookDataHomeController>();

  // Observable variables
  final RxList<IndustryProfessionalModel> allProfessionals =
      <IndustryProfessionalModel>[].obs;
  final RxList<IndustryProfessionalModel> pendingProfessionals =
      <IndustryProfessionalModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllProfessionals();
  }

  // Fetch all industry professionals for the current nook
  Future<void> fetchAllProfessionals() async {
    try {
      final nookId = _nookDataController.nookModel.value?.docID;
      if (nookId == null || nookId.isEmpty) {
        allProfessionals.value = [];
        pendingProfessionals.value = [];
        return;
      }

      isLoading.value = true;
      error.value = '';

      // Query Firestore for all industry professionals
      final QuerySnapshot querySnapshot =
          await _firestore
              .collection('nook')
              .doc(nookId)
              .collection('industry Professionals')
              .get();

      // Convert query results to IndustryProfessionalModel objects
      final List<IndustryProfessionalModel> fetchedProfessionals =
          querySnapshot.docs
              .map((doc) {
                try {
                  final data = doc.data() as Map<String, dynamic>;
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

      allProfessionals.value = fetchedProfessionals;

      // Filter pending professionals (not verified or not active)
      pendingProfessionals.value =
          fetchedProfessionals
              .where(
                (professional) =>
                    !professional.isVerified || !professional.isActive,
              )
              .toList();
    } catch (e) {
      error.value = 'Failed to fetch industry professionals: ${e.toString()}';
      print('Error fetching professionals: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Refresh the professionals list
  Future<void> refreshProfessionals() async {
    await fetchAllProfessionals();
  }

  // Approve a professional
  Future<void> approveProfessional(String professionalId) async {
    try {
      final nookId = _nookDataController.nookModel.value?.docID;
      if (nookId == null || nookId.isEmpty) return;

      await _firestore
          .collection('nook')
          .doc(nookId)
          .collection('industry Professionals')
          .doc(professionalId)
          .update({
            'isVerified': true,
            'isActive': true,
            'updatedAt': DateTime.now().toIso8601String(),
          });

      // Refresh the list
      await fetchAllProfessionals();
    } catch (e) {
      error.value = 'Failed to approve professional: ${e.toString()}';
    }
  }

  // Reject a professional
  Future<void> rejectProfessional(String professionalId) async {
    try {
      final nookId = _nookDataController.nookModel.value?.docID;
      if (nookId == null || nookId.isEmpty) return;

      await _firestore
          .collection('nook')
          .doc(nookId)
          .collection('industry Professionals')
          .doc(professionalId)
          .delete();

      // Refresh the list
      await fetchAllProfessionals();
    } catch (e) {
      error.value = 'Failed to reject professional: ${e.toString()}';
    }
  }

  // Deactivate a professional
  Future<void> deactivateProfessional(String professionalId) async {
    try {
      final nookId = _nookDataController.nookModel.value?.docID;
      if (nookId == null || nookId.isEmpty) return;

      await _firestore
          .collection('nook')
          .doc(nookId)
          .collection('industry Professionals')
          .doc(professionalId)
          .update({
            'isActive': false,
            'updatedAt': DateTime.now().toIso8601String(),
          });

      // Refresh the list
      await fetchAllProfessionals();
    } catch (e) {
      error.value = 'Failed to deactivate professional: ${e.toString()}';
    }
  }

  // Get professional count
  int get professionalCount => allProfessionals.length;

  // Get pending requests count
  int get pendingRequestsCount => pendingProfessionals.length;
}
