import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/post_report_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class CommunityPostReportsController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final RxList<PostReportModel> reports = <PostReportModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString selectedStatus = 'all'.obs;
  final RxString selectedReason = 'all'.obs;

  // Filter options
  final List<String> statusFilters = [
    'all',
    'pending',
    'reviewed',
    'resolved',
    'dismissed',
  ];
  final List<String> reasonFilters = [
    'all',
    'Spam or misleading',
    'Hate speech or symbols',
    'Violence or dangerous organizations',
    'Harassment or bullying',
    'Nudity or sexual activity',
    'False information',
    'Other',
  ];

  // Debug method to test Firebase connection
  Future<void> debugFirebaseConnection() async {
    try {
      log('=== DEBUG: Testing Firebase Connection ===');

      // Try to get the nook data controller
      NookDataHomeController? nookDataController;
      try {
        nookDataController = Get.find<NookDataHomeController>();
        log('✓ NookDataHomeController found');
      } catch (e) {
        log('✗ NookDataHomeController not found: $e');
        return;
      }

      final nookId = nookDataController.nookModel.value?.docID;
      log('Nook ID: $nookId');

      if (nookId == null) {
        log('✗ Nook ID is null');
        return;
      }

      // Test the exact Firebase path
      final testPath = 'nook/$nookId/community_post_report';
      log('Testing path: $testPath');

      // Try to get all documents from the collection
      final querySnapshot =
          await _firestore
              .collection('nook')
              .doc(nookId)
              .collection('community_post_report')
              .get();

      log('✓ Found ${querySnapshot.docs.length} documents in collection');

      if (querySnapshot.docs.isNotEmpty) {
        log('First document data: ${querySnapshot.docs.first.data()}');
      }

      // Test ordering
      final orderedSnapshot =
          await _firestore
              .collection('nook')
              .doc(nookId)
              .collection('community_post_report')
              .orderBy('reportedAt', descending: true)
              .get();

      log('✓ Ordered query returned ${orderedSnapshot.docs.length} documents');
    } catch (e) {
      log('✗ Debug Firebase connection error: $e');
    }
  }

  @override
  void onInit() {
    super.onInit();
    // Fetch reports immediately
    log('CommunityPostReportsController initialized');
    // Run debug test first
    debugFirebaseConnection().then((_) => fetchReports());
  }

  Future<void> fetchReports() async {
    try {
      isLoading.value = true;
      log('Starting to fetch reports...');

      // Try to get the nook data controller, if not available, return early
      NookDataHomeController? nookDataController;
      try {
        nookDataController = Get.find<NookDataHomeController>();
        log('NookDataHomeController found successfully');
      } catch (e) {
        log('NookDataHomeController not found: $e');
        isLoading.value = false;
        return;
      }

      final nookId = nookDataController.nookModel.value?.docID;
      log('Nook ID: $nookId');
      if (nookId == null) {
        log('Nook ID is null');
        isLoading.value = false;
        return;
      }

      log('Fetching reports for nook: $nookId');

      final querySnapshot =
          await _firestore
              .collection('nook')
              .doc(nookId)
              .collection('community_post_report')
              .orderBy('reportedAt', descending: true)
              .get();

      log('Found ${querySnapshot.docs.length} reports');

      final List<PostReportModel> fetchedReports = [];

      for (var doc in querySnapshot.docs) {
        try {
          final data = doc.data();
          log('Processing report: ${doc.id}');
          log('Report data: $data');

          // Add the document ID to the data
          data['id'] = doc.id;

          // Fetch additional post information if available
          if (data['postId'] != null) {
            try {
              final postDoc =
                  await _firestore
                      .collection('nook')
                      .doc(nookId)
                      .collection('community_posts')
                      .doc(data['postId'])
                      .get();

              if (postDoc.exists) {
                final postData = postDoc.data()!;
                data['postContent'] =
                    postData['content'] ?? 'Content not available';
                data['postAuthorName'] = postData['username'] ?? 'Unknown User';
                data['postAuthorId'] = postData['userId'] ?? '';
              } else {
                data['postContent'] = 'Post has been deleted';
                data['postAuthorName'] = 'Unknown User';
                data['postAuthorId'] = '';
              }
            } catch (e) {
              log('Error fetching post data: $e');
              data['postContent'] = 'Error loading post content';
              data['postAuthorName'] = 'Unknown User';
              data['postAuthorId'] = '';
            }
          }

          // Fetch reporter information
          if (data['userId'] != null) {
            try {
              final userDoc =
                  await _firestore
                      .collection('users')
                      .doc(data['userId'])
                      .get();

              if (userDoc.exists) {
                final userData = userDoc.data()!;
                data['reporterName'] =
                    '${userData['firstName'] ?? ''} ${userData['lastName'] ?? ''}'
                        .trim();
                data['reporterImage'] = userData['userImageURL'] ?? '';
              } else {
                data['reporterName'] = 'Unknown User';
                data['reporterImage'] = '';
              }
            } catch (e) {
              log('Error fetching user data: $e');
              data['reporterName'] = 'Unknown User';
              data['reporterImage'] = '';
            }
          }

          // Set default status if not present
          if (data['status'] == null) {
            data['status'] = 'pending';
          }

          final report = PostReportModel.fromMap(data);
          fetchedReports.add(report);
          log('Successfully parsed report: ${report.id}');
        } catch (e) {
          log('Error parsing report ${doc.id}: $e');
        }
      }

      reports.value = fetchedReports;
      log('Total reports loaded: ${reports.length}');
    } catch (e) {
      log('Error fetching reports: $e');
    } finally {
      isLoading.value = false;
    }
  }

  List<PostReportModel> get filteredReports {
    return reports.where((report) {
      bool statusMatch =
          selectedStatus.value == 'all' ||
          report.status == selectedStatus.value;
      bool reasonMatch =
          selectedReason.value == 'all' ||
          report.reason == selectedReason.value;
      return statusMatch && reasonMatch;
    }).toList();
  }

  Future<void> updateReportStatus(
    String reportId,
    String status,
    String? adminAction,
    String? adminNotes,
  ) async {
    try {
      // Try to get the nook data controller, if not available, return early
      NookDataHomeController? nookDataController;
      try {
        nookDataController = Get.find<NookDataHomeController>();
      } catch (e) {
        log('NookDataHomeController not found: $e');
        return;
      }

      final nookId = nookDataController.nookModel.value?.docID;
      if (nookId == null) return;

      // Try to get the user controller, if not available, use default admin name
      String adminName = 'Admin';
      try {
        final userController = Get.find<UserProfileController>();
        final adminUser = userController.userProfile.value;
        adminName =
            adminUser != null
                ? '${adminUser.firstName} ${adminUser.lastName}'
                : 'Admin';
      } catch (e) {
        log('UserProfileController not found: $e');
      }

      log('Updating report status: $reportId to $status');

      await _firestore
          .collection('nook')
          .doc(nookId)
          .collection('community_post_report')
          .doc(reportId)
          .update({
            'status': status,
            'adminAction': adminAction,
            'adminNotes': adminNotes,
            'reviewedAt': FieldValue.serverTimestamp(),
            'reviewedBy': adminName,
          });

      log('Report status updated successfully');

      // Refresh the reports
      await fetchReports();
    } catch (e) {
      log('Error updating report status: $e');
    }
  }

  Future<void> deleteReportedPost(String postId) async {
    try {
      // Try to get the nook data controller, if not available, return early
      NookDataHomeController? nookDataController;
      try {
        nookDataController = Get.find<NookDataHomeController>();
      } catch (e) {
        log('NookDataHomeController not found: $e');
        return;
      }

      final nookId = nookDataController.nookModel.value?.docID;
      if (nookId == null) return;

      await _firestore
          .collection('nook')
          .doc(nookId)
          .collection('community_posts')
          .doc(postId)
          .delete();

      // Refresh the reports
      await fetchReports();
    } catch (e) {
      log('Error deleting reported post: $e');
    }
  }

  String getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()}y ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()}mo ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  String getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return '#FFA500'; // Orange
      case 'reviewed':
        return '#2196F3'; // Blue
      case 'resolved':
        return '#4CAF50'; // Green
      case 'dismissed':
        return '#9E9E9E'; // Grey
      default:
        return '#000000'; // Black
    }
  }

  String getActionText(String? action) {
    switch (action) {
      case 'warn_user':
        return 'User Warned';
      case 'delete_post':
        return 'Post Deleted';
      case 'ban_user':
        return 'User Banned';
      case 'no_action':
        return 'No Action Taken';
      default:
        return 'No Action';
    }
  }

  int get pendingReportsCount =>
      reports.where((report) => report.status == 'pending').length;
  int get totalReportsCount => reports.length;
}
