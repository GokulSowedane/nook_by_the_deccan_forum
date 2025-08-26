import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';

class NookPeoplesListController extends GetxController {
  RxList<UserProfileModel> users = <UserProfileModel>[].obs;
  RxList<UserProfileModel> filteredUsers = <UserProfileModel>[].obs;
  RxString searchQuery = ''.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    searchQuery.listen((query) => filterUsers(query));
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    isLoading.value = true;
    try {
      final nookController = Get.find<NookDataHomeController>();
      final nook = nookController.nookModel.value;
      if (nook == null || nook.users.isEmpty) {
        users.clear();
        filteredUsers.clear();
        isLoading.value = false;
        return;
      }
      List<UserProfileModel> fetched = [];
      for (final userId in nook.users) {
        final doc =
            await FirebaseFirestore.instance
                .collection('users')
                .doc(userId)
                .get();
        if (doc.exists) {
          fetched.add(UserProfileModel.fromMap(doc.data()!));
        }
      }
      users.assignAll(fetched);
      filterUsers(searchQuery.value);
    } finally {
      isLoading.value = false;
    }
  }

  void filterUsers(String query) {
    if (query.isEmpty) {
      filteredUsers.assignAll(users);
    } else {
      filteredUsers.assignAll(
        users.where(
          (u) =>
              (u.firstName ?? '').toLowerCase().contains(query.toLowerCase()) ||
              (u.lastName ?? '').toLowerCase().contains(query.toLowerCase()) ||
              (u.emailId ?? '').toLowerCase().contains(query.toLowerCase()) ||
              (u.profession ?? '').toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }
}
