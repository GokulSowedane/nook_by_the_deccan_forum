import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/post_report_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';

class PostReportsController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RxList<PostReportModel> reports = <PostReportModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString selectedStatus = 'all'.obs;

  // Debug function to test Firebase connection
  Future<void> testFirebaseConnection() async {
    try {
      print('Testing Firebase connection...');
      final testDoc = await _firestore.collection('test').doc('test').get();
      print('Firebase connection successful');
    } catch (e) {
      print('Firebase connection failed: $e');
    }
  }

  // Debug function to check if nook exists and has ReportedPosts collection
  Future<void> debugNookAndCollection({String? nookID}) async {
    if (nookID == null) {
      print('Error: nookID is null');
      return;
    }

    try {
      print('Checking if nook exists: $nookID');
      final nookDoc = await _firestore.collection('nook').doc(nookID).get();

      if (nookDoc.exists) {
        print('Nook exists: ${nookDoc.data()}');

        // Check if ReportedPosts collection exists
        final reportsQuery =
            await _firestore
                .collection('nook')
                .doc(nookID)
                .collection('ReportedPosts')
                .limit(1)
                .get();

        print(
          'ReportedPosts collection exists with ${reportsQuery.docs.length} documents',
        );

        if (reportsQuery.docs.isNotEmpty) {
          print('Sample document: ${reportsQuery.docs.first.data()}');

          // Check if the reported post exists in Social Feeds Post collection
          final postId = reportsQuery.docs.first.data()['postId'];
          if (postId != null) {
            print('Checking for post ID: $postId');

            final socialPostDoc =
                await _firestore
                    .collection('nook')
                    .doc(nookID)
                    .collection('Social Feeds Post')
                    .doc(postId)
                    .get();

            if (socialPostDoc.exists) {
              print('Social feed post found: ${socialPostDoc.data()}');
            } else {
              print('Social feed post not found');
            }

            // Also check community posts
            final communityPostDoc =
                await _firestore
                    .collection('nook')
                    .doc(nookID)
                    .collection('community_posts')
                    .doc(postId)
                    .get();

            if (communityPostDoc.exists) {
              print('Community post found: ${communityPostDoc.data()}');
            } else {
              print('Community post not found');
            }
          }
        }
      } else {
        print('Nook does not exist');
      }
    } catch (e) {
      print('Error checking nook and collection: $e');
    }
  }

  Future<void> fetchReports({String? nookID}) async {
    if (nookID == null) {
      print('Error: nookID is null');
      return;
    }

    print('Fetching reports for nookID: $nookID');
    isLoading.value = true;
    try {
      print('Querying Firebase collection: nook/$nookID/ReportedPosts');
      final QuerySnapshot querySnapshot =
          await _firestore
              .collection('nook')
              .doc(nookID)
              .collection('ReportedPosts')
              .orderBy('timestamp', descending: true)
              .get();

      print('Query completed. Found ${querySnapshot.docs.length} documents');

      final List<PostReportModel> fetchedReports = [];

      for (var doc in querySnapshot.docs) {
        try {
          final data = doc.data() as Map<String, dynamic>;
          data['id'] = doc.id;
          print('Processing document ${doc.id}: ${data.toString()}');

          // Fetch additional post information if available
          if (data['postId'] != null) {
            try {
              print('Attempting to fetch post with ID: ${data['postId']}');

              // Try to fetch from Social Feeds Post collection first
              final socialPostDoc =
                  await _firestore
                      .collection('nook')
                      .doc(nookID)
                      .collection('Social Feeds Post')
                      .doc(data['postId'])
                      .get();

              print('Social post doc exists: ${socialPostDoc.exists}');

              if (socialPostDoc.exists) {
                final socialPostData = socialPostDoc.data()!;
                print('Social post data: $socialPostData');
                final socialPost = SocialFeedsPostModel.fromMap(socialPostData);
                data['postContent'] = socialPost.content;
                data['postAuthorName'] = socialPost.username;
                data['postAuthorId'] = socialPost.userId;
                print(
                  'Found social feed post: ${socialPost.username} - ${socialPost.content}',
                );
              } else {
                print('Social feed post not found, trying community posts...');
                // Try community posts as fallback
                final communityPostDoc =
                    await _firestore
                        .collection('nook')
                        .doc(nookID)
                        .collection('community_posts')
                        .doc(data['postId'])
                        .get();

                print('Community post doc exists: ${communityPostDoc.exists}');

                if (communityPostDoc.exists) {
                  final postData = communityPostDoc.data()!;
                  print('Community post data: $postData');
                  data['postContent'] =
                      postData['content'] ?? 'Content not available';
                  data['postAuthorName'] =
                      postData['username'] ?? 'Unknown User';
                  data['postAuthorId'] = postData['userId'] ?? '';
                  print(
                    'Found community post: ${data['postAuthorName']} - ${data['postContent']}',
                  );
                } else {
                  data['postContent'] = 'Post has been deleted';
                  data['postAuthorName'] = 'Unknown User';
                  data['postAuthorId'] = '';
                  print('Post not found in either collection');
                }
              }
            } catch (e) {
              print('Error fetching post data: $e');
              print('Error stack trace: ${StackTrace.current}');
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
              print('Error fetching user data: $e');
              data['reporterName'] = 'Unknown User';
              data['reporterImage'] = '';
            }
          }

          // Set default status if not present
          if (data['status'] == null) {
            data['status'] = 'pending';
          }

          // Handle timestamp conversion
          if (data['timestamp'] != null && data['reportedAt'] == null) {
            data['reportedAt'] = data['timestamp'];
          }

          print('Final data before creating PostReportModel: $data');
          final report = PostReportModel.fromMap(data);
          fetchedReports.add(report);
          print(
            'Successfully created report for: ${report.postAuthorName} - ${report.postContent}',
          );
        } catch (e) {
          print('Error parsing report ${doc.id}: $e');
        }
      }

      print('Successfully parsed ${fetchedReports.length} reports');
      reports.value = fetchedReports;
    } catch (e) {
      print('Error fetching reports: $e');
      print('Error stack trace: ${StackTrace.current}');

      String errorMessage = 'Failed to fetch reports';
      if (e.toString().contains('permission-denied')) {
        errorMessage =
            'Permission denied. Please check Firebase security rules.';
      } else if (e.toString().contains('not-found')) {
        errorMessage =
            'Collection not found. Please check the collection path.';
      } else if (e.toString().contains('unavailable')) {
        errorMessage =
            'Firebase service unavailable. Please check your internet connection.';
      }

      Get.snackbar(
        'Error',
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
      );
    } finally {
      isLoading.value = false;
    }
  }

  List<PostReportModel> get filteredReports {
    if (selectedStatus.value == 'all') {
      return reports;
    }
    return reports
        .where((report) => report.status == selectedStatus.value)
        .toList();
  }

  Future<void> updateReportStatus({
    required String nookID,
    required String reportId,
    required String status,
    String? adminAction,
    String? adminNotes,
  }) async {
    try {
      // Get the report details first
      final reportIndex = reports.indexWhere((report) => report.id == reportId);
      if (reportIndex == -1) {
        throw Exception('Report not found');
      }

      final report = reports[reportIndex];

      // Perform the specific admin action
      if (adminAction != null) {
        await _performAdminAction(
          nookID: nookID,
          report: report,
          action: adminAction,
        );
      }

      // Update the report status
      await _firestore
          .collection('nook')
          .doc(nookID)
          .collection('ReportedPosts')
          .doc(reportId)
          .update({
            'status': status,
            'adminAction': adminAction,
            'adminNotes': adminNotes,
            'reviewedAt': FieldValue.serverTimestamp(),
            'reviewedBy': 'admin', // You can replace this with actual admin ID
          });

      // Update local data
      if (reportIndex != -1) {
        final updatedReport = reports[reportIndex].copyWith(
          status: status,
          adminAction: adminAction,
          adminNotes: adminNotes,
          reviewedAt: DateTime.now(),
          reviewedBy: 'admin',
        );
        reports[reportIndex] = updatedReport;
      }

      Get.snackbar(
        'Success',
        'Report status updated successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      print('Error updating report status: $e');
      Get.snackbar(
        'Error',
        'Failed to update report status: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> _performAdminAction({
    required String nookID,
    required PostReportModel report,
    required String action,
  }) async {
    try {
      switch (action) {
        case 'delete_post':
          await _deletePost(nookID: nookID, report: report);
          break;
        case 'warn_user':
          await _warnUser(nookID: nookID, report: report);
          break;
        case 'dismiss_report':
          await _dismissReport(nookID: nookID, report: report);
          break;
        case 'ban_user':
          await _banUser(nookID: nookID, report: report);
          break;
        default:
          print('Unknown admin action: $action');
      }
    } catch (e) {
      print('Error performing admin action $action: $e');
      rethrow;
    }
  }

  Future<void> _deletePost({
    required String nookID,
    required PostReportModel report,
  }) async {
    try {
      print('Deleting post: ${report.postId}');

      // Try to delete from Social Feeds Post collection first
      final socialPostRef = _firestore
          .collection('nook')
          .doc(nookID)
          .collection('Social Feeds Post')
          .doc(report.postId);

      final socialPostDoc = await socialPostRef.get();
      if (socialPostDoc.exists) {
        await socialPostRef.delete();
        print('Post deleted from Social Feeds Post collection');
        return;
      }

      // Try community posts as fallback
      final communityPostRef = _firestore
          .collection('nook')
          .doc(nookID)
          .collection('community_posts')
          .doc(report.postId);

      final communityPostDoc = await communityPostRef.get();
      if (communityPostDoc.exists) {
        await communityPostRef.delete();
        print('Post deleted from community_posts collection');
        return;
      }

      throw Exception('Post not found in any collection');
    } catch (e) {
      print('Error deleting post: $e');
      rethrow;
    }
  }

  Future<void> _dismissReport({
    required String nookID,
    required PostReportModel report,
  }) async {
    try {
      print('Dismissing report: ${report.id}');
      // The report status will be updated to 'dismissed' in the main update function
      // This method can be used for any additional dismissal logic if needed
    } catch (e) {
      print('Error dismissing report: $e');
      rethrow;
    }
  }

  Future<void> _warnUser({
    required String nookID,
    required PostReportModel report,
  }) async {
    try {
      print('Warning user: ${report.postAuthorId}');

      // Get the NookDataHomeController
      final nookController = Get.find<NookDataHomeController>();
      final currentNook = nookController.nookModel.value;

      if (currentNook != null) {
        // Add user to warnedUserList if not already present
        if (!currentNook.warnedUserList.contains(report.postAuthorId)) {
          log(report.postAuthorId.toString());
          final updatedWarnedList = List<String>.from(
            currentNook.warnedUserList,
          )..add(report.postAuthorId);

          // Update the nook document
          await _firestore.collection('nook').doc(nookID).update({
            'warnedUserList': updatedWarnedList,
          });

          // Update the local nook model
          nookController.nookModel.value = currentNook.copyWith(
            warnedUserList: updatedWarnedList,
          );

          print('User warned successfully');
        } else {
          print('User already warned');
        }
      } else {
        throw Exception('Nook data not available');
      }
    } catch (e) {
      print('Error warning user: $e');
      rethrow;
    }
  }

  Future<void> _banUser({
    required String nookID,
    required PostReportModel report,
  }) async {
    try {
      print('Banning user: ${report.postAuthorId}');

      // Get the NookDataHomeController
      final nookController = Get.find<NookDataHomeController>();
      final currentNook = nookController.nookModel.value;

      if (currentNook != null) {
        // Add user to bannedUserList if not already present
        if (!currentNook.bannedUserList.contains(report.postAuthorId)) {
          final updatedBannedList = List<String>.from(
            currentNook.bannedUserList,
          )..add(report.postAuthorId);

          // Update the nook document
          await _firestore.collection('nook').doc(nookID).update({
            'bannedUserList': updatedBannedList,
          });

          // Update the local nook model
          nookController.nookModel.value = currentNook.copyWith(
            bannedUserList: updatedBannedList,
          );

          print('User banned successfully');
        } else {
          print('User already banned');
        }
      } else {
        throw Exception('Nook data not available');
      }
    } catch (e) {
      print('Error banning user: $e');
      rethrow;
    }
  }

  void setStatusFilter(String status) {
    selectedStatus.value = status;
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

  String getStatusText(String status) {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'resolved':
        return 'Resolved';
      case 'dismissed':
        return 'Dismissed';
      default:
        return 'Unknown';
    }
  }

  // Utility method to check if a user is warned
  Future<bool> isUserWarned({
    required String nookID,
    required String userId,
  }) async {
    try {
      final nookController = Get.find<NookDataHomeController>();
      final currentNook = nookController.nookModel.value;

      if (currentNook != null) {
        return currentNook.warnedUserList.contains(userId);
      }
      return false;
    } catch (e) {
      print('Error checking if user is warned: $e');
      return false;
    }
  }

  // Utility method to check if a user is banned
  Future<bool> isUserBanned({
    required String nookID,
    required String userId,
  }) async {
    try {
      final nookController = Get.find<NookDataHomeController>();
      final currentNook = nookController.nookModel.value;

      if (currentNook != null) {
        return currentNook.bannedUserList.contains(userId);
      }
      return false;
    } catch (e) {
      print('Error checking if user is banned: $e');
      return false;
    }
  }

  // Utility method to remove user from warned list
  Future<void> removeUserWarning({
    required String nookID,
    required String userId,
  }) async {
    try {
      final nookController = Get.find<NookDataHomeController>();
      final currentNook = nookController.nookModel.value;

      if (currentNook != null) {
        final updatedWarnedList = List<String>.from(currentNook.warnedUserList)
          ..remove(userId);

        await _firestore.collection('nook').doc(nookID).update({
          'warnedUserList': updatedWarnedList,
        });

        nookController.nookModel.value = currentNook.copyWith(
          warnedUserList: updatedWarnedList,
        );

        print('User warning removed successfully');
      }
    } catch (e) {
      print('Error removing user warning: $e');
      rethrow;
    }
  }

  // Utility method to unban a user
  Future<void> unbanUser({
    required String nookID,
    required String userId,
  }) async {
    try {
      final nookController = Get.find<NookDataHomeController>();
      final currentNook = nookController.nookModel.value;

      if (currentNook != null) {
        final updatedBannedList = List<String>.from(currentNook.bannedUserList)
          ..remove(userId);

        await _firestore.collection('nook').doc(nookID).update({
          'bannedUserList': updatedBannedList,
        });

        nookController.nookModel.value = currentNook.copyWith(
          bannedUserList: updatedBannedList,
        );

        print('User unbanned successfully');
      }
    } catch (e) {
      print('Error unbanning user: $e');
      rethrow;
    }
  }
}
