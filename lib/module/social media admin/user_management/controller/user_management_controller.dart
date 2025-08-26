import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook/nook_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_user_model/nook_user_model.dart';

class UserManagementController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Observable variables
  final RxList<NookUserModel> users = <NookUserModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt totalUsers = 0.obs;
  final RxInt pendingRequestsCount = 0.obs;
  final Rx<NookModel?> nookData = Rx<NookModel?>(null);

  // Search and filter variables
  final RxString searchQuery = ''.obs;
  final RxString selectedUserType = 'All'.obs;

  // Fetch all users for a specific nook
  Future<void> fetchUsers(String nookID) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Get nook document
      final nookDoc = await _firestore.collection('nook').doc(nookID).get();

      if (!nookDoc.exists) {
        errorMessage.value = 'Nook not found';
        return;
      }

      // Parse nook data
      final nookDataMap = nookDoc.data()!;
      nookData.value = NookModel.fromMap(nookDataMap);

      // Fetch participants from nook-nookid-participants collection
      final participantsSnapshot =
          await _firestore
              .collection('nook')
              .doc(nookID)
              .collection('participants')
              .get();

      final List<NookUserModel> userList = [];

      for (QueryDocumentSnapshot participantDoc in participantsSnapshot.docs) {
        try {
          final participantData = participantDoc.data() as Map<String, dynamic>;
          // Add the document ID to the data
          participantData['docID'] = participantDoc.id;

          final nookUser = NookUserModel.fromMap(participantData);
          userList.add(nookUser);
        } catch (e) {
          debugPrint('Error parsing participant ${participantDoc.id}: $e');
        }
      }

      users.value = userList;
      totalUsers.value = userList.length;

      // Fetch pending requests count and start listening for changes
      await fetchPendingRequestsCount(nookID);
      startListeningToPendingRequests(nookID);
    } catch (e) {
      errorMessage.value = 'Error fetching users: $e';
      debugPrint('Error in fetchUsers: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Fetch pending requests count
  Future<void> fetchPendingRequestsCount(String nookID) async {
    try {
      final pendingRequestsSnapshot =
          await _firestore
              .collection('join_requests')
              .where('nookID', isEqualTo: nookID)
              .where('status', isEqualTo: 'pending')
              .get();

      pendingRequestsCount.value = pendingRequestsSnapshot.docs.length;
    } catch (e) {
      debugPrint('Error fetching pending requests count: $e');
      pendingRequestsCount.value = 0;
    }
  }

  // Refresh pending requests count
  Future<void> refreshPendingRequestsCount(String nookID) async {
    await fetchPendingRequestsCount(nookID);
  }

  // Start listening to pending requests count changes
  void startListeningToPendingRequests(String nookID) {
    _firestore
        .collection('join_requests')
        .where('nookID', isEqualTo: nookID)
        .where('status', isEqualTo: 'pending')
        .snapshots()
        .listen((snapshot) {
          pendingRequestsCount.value = snapshot.docs.length;
        });
  }

  // Promote user to manager
  Future<bool> promoteToManager(String userId, String nookID) async {
    try {
      // Update participant document
      await _firestore
          .collection('nook')
          .doc(nookID)
          .collection('participants')
          .doc(userId)
          .update({'isNookManager': true, 'isNookAdmin': false});

      // Add user to nook's managers list
      await _firestore.collection('nook').doc(nookID).update({
        'manager': FieldValue.arrayUnion([userId]),
      });

      // Refresh the user list
      await fetchUsers(nookID);

      Get.snackbar(
        'Success',
        'User promoted to manager successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to promote user: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
  }

  // Demote manager to user
  Future<bool> demoteToUser(String userId, String nookID) async {
    try {
      // Update participant document
      await _firestore
          .collection('nook')
          .doc(nookID)
          .collection('participants')
          .doc(userId)
          .update({'isNookManager': false, 'isNookAdmin': false});

      // Remove user from nook's managers list
      await _firestore.collection('nook').doc(nookID).update({
        'manager': FieldValue.arrayRemove([userId]),
      });

      // Refresh the user list
      await fetchUsers(nookID);

      Get.snackbar(
        'Success',
        'Manager demoted to user successfully',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to demote manager: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
  }

  // Delete user from nook
  Future<bool> deleteUser(String userId, String nookID) async {
    try {
      // Remove participant document
      await _firestore
          .collection('nook')
          .doc(nookID)
          .collection('participants')
          .doc(userId)
          .delete();

      // Remove user from nook's users array
      await _firestore.collection('nook').doc(nookID).update({
        'users': FieldValue.arrayRemove([userId]),
      });

      // Refresh the user list
      await fetchUsers(nookID);

      Get.snackbar(
        'Success',
        'User removed from nook successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to remove user: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
  }

  // Block/Unblock user
  Future<bool> toggleUserBlock(String userId, String nookID, bool block) async {
    try {
      await _firestore
          .collection('nook')
          .doc(nookID)
          .collection('participants')
          .doc(userId)
          .update({'isBlockedUser': block});

      // Update nook's banned user list
      if (block) {
        await _firestore.collection('nook').doc(nookID).update({
          'bannedUserList': FieldValue.arrayUnion([userId]),
        });
      } else {
        await _firestore.collection('nook').doc(nookID).update({
          'bannedUserList': FieldValue.arrayRemove([userId]),
        });
      }

      // Refresh the user list
      await fetchUsers(nookID);

      Get.snackbar(
        'Success',
        block ? 'User blocked successfully' : 'User unblocked successfully',
        backgroundColor: block ? Colors.red : Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to ${block ? 'block' : 'unblock'} user: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
  }

  // Warn/Unwarn user
  Future<bool> toggleUserWarning(
    String userId,
    String nookID,
    bool warn,
  ) async {
    try {
      await _firestore
          .collection('nook')
          .doc(nookID)
          .collection('participants')
          .doc(userId)
          .update({'isWarnedUser': warn});

      // Update nook's warned user list
      if (warn) {
        await _firestore.collection('nook').doc(nookID).update({
          'warnedUserList': FieldValue.arrayUnion([userId]),
        });
      } else {
        await _firestore.collection('nook').doc(nookID).update({
          'warnedUserList': FieldValue.arrayRemove([userId]),
        });
      }

      // Refresh the user list
      await fetchUsers(nookID);

      Get.snackbar(
        'Success',
        warn ? 'User warned successfully' : 'User warning removed successfully',
        backgroundColor: warn ? Colors.orange : Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to ${warn ? 'warn' : 'remove warning from'} user: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
  }

  // Get filtered users based on search and type
  List<NookUserModel> get filteredUsers {
    List<NookUserModel> filtered = users;

    // Filter by search query
    if (searchQuery.value.isNotEmpty) {
      filtered =
          filtered.where((user) {
            final email = user.userEmail.toLowerCase();
            final query = searchQuery.value.toLowerCase();

            return email.contains(query);
          }).toList();
    }

    // Filter by user type
    if (selectedUserType.value != 'All') {
      filtered =
          filtered.where((user) {
            switch (selectedUserType.value) {
              case 'Admin':
                return user.isNookAdmin == true;
              case 'Manager':
                return user.isNookManager == true;
              case 'Professional':
                return user.isProfessionalUser == true;
              case 'User':
                return user.isNookAdmin != true && user.isNookManager != true;
              case 'Blocked':
                return user.isBlockedUser == true;
              case 'Warned':
                return user.isWarnedUser == true;
              default:
                return true;
            }
          }).toList();
    }

    return filtered;
  }

  // Get user type string
  String getUserType(NookUserModel user) {
    if (user.isBlockedUser == true) return 'Blocked';
    if (user.isWarnedUser == true) return 'Warned';
    if (user.isNookAdmin == true) return 'Admin';
    if (user.isNookManager == true) return 'Manager';
    if (user.isProfessionalUser == true) return 'Professional';
    return 'User';
  }

  // Get user type color
  Color getUserTypeColor(String userType) {
    switch (userType) {
      case 'Admin':
        return Colors.red;
      case 'Manager':
        return Colors.orange;
      case 'Professional':
        return Colors.purple;
      case 'User':
        return Colors.green;
      case 'Blocked':
        return Colors.grey;
      case 'Warned':
        return Colors.amber;
      default:
        return Colors.green;
    }
  }

  // Clear search
  void clearSearch() {
    searchQuery.value = '';
  }

  // Update search query
  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  // Update selected user type
  void updateSelectedUserType(String type) {
    selectedUserType.value = type;
  }

  // Get total number of managers
  int get totalManagers {
    return users.where((user) => user.isNookManager == true).length;
  }

  // Get total number of admins
  int get totalAdmins {
    return users.where((user) => user.isNookAdmin == true).length;
  }

  // Get total number of blocked users
  int get totalBlockedUsers {
    return users.where((user) => user.isBlockedUser == true).length;
  }

  // Get total number of warned users
  int get totalWarnedUsers {
    return users.where((user) => user.isWarnedUser == true).length;
  }

  // Get total number of professionals
  int get totalProfessionals {
    return users.where((user) => user.isProfessionalUser == true).length;
  }

  @override
  void onClose() {
    // Clean up any active listeners
    super.onClose();
  }
}
