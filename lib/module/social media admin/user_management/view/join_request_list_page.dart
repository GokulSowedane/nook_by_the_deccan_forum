import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nook_by_the_deccan_forum/data/models/join_request/join_request_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_user_model/nook_user_model.dart';

class PendingRequestListPage extends StatefulWidget {
  final String nookID;

  const PendingRequestListPage({super.key, required this.nookID});

  @override
  State<PendingRequestListPage> createState() => _PendingRequestListPageState();
}

class _PendingRequestListPageState extends State<PendingRequestListPage> {
  bool _isLoading = false;
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_isLoading) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Please wait for the operation to complete'),
              backgroundColor: Colors.orange,
            ),
          );
          return false;
        }
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          elevation: 0,

          title: const Text("Join Requests"),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                _refreshIndicatorKey.currentState?.show();
              },
            ),
          ],
        ),
        body: RefreshIndicator(
          key: _refreshIndicatorKey,
          onRefresh: () async {
            setState(() {});
          },
          child: StreamBuilder<QuerySnapshot>(
            stream:
                FirebaseFirestore.instance
                    .collection('join_requests')
                    .where('nookID', isEqualTo: widget.nookID)
                    .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(color: Color(0xFF2E3A59)),
                      SizedBox(height: 16),
                      Text(
                        'Loading requests...',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                );
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.group_add_outlined,
                        size: 80,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "No join requests",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "When users request to join, they'll appear here",
                        style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                      ),
                    ],
                  ),
                );
              }

              final List<JoinRequestModel> requests =
                  snapshot.data!.docs.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return JoinRequestModel.fromMap({...data, 'docID': doc.id});
                  }).toList();

              // Separate pending and rejected requests
              final pendingRequests =
                  requests
                      .where((r) => r.status.toLowerCase() == 'pending')
                      .toList();
              final rejectedRequests =
                  requests
                      .where((r) => r.status.toLowerCase() == 'rejected')
                      .toList();

              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Pending Requests Section
                  if (pendingRequests.isNotEmpty) ...[
                    _buildSectionHeader(
                      'Pending Requests',
                      pendingRequests.length,
                      Colors.orange,
                    ),
                    const SizedBox(height: 12),
                    ...pendingRequests.map(
                      (request) => _buildRequestCard(request, false),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Rejected Requests Section
                  if (rejectedRequests.isNotEmpty) ...[
                    _buildSectionHeader(
                      'Rejected Requests',
                      rejectedRequests.length,
                      Colors.red,
                    ),
                    const SizedBox(height: 12),
                    ...rejectedRequests.map(
                      (request) => _buildRequestCard(request, true),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            title.contains('Pending') ? Icons.pending : Icons.cancel_outlined,
            color: color,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestCard(JoinRequestModel request, bool isRejected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color:
                          isRejected
                              ? Colors.red.withOpacity(0.3)
                              : Colors.green.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                  child: ClipOval(
                    child:
                        request.userImageURL.isNotEmpty
                            ? Image.network(
                              request.userImageURL,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey[200],
                                  child: const Icon(
                                    Icons.person,
                                    size: 30,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            )
                            : Container(
                              color: Colors.grey[200],
                              child: const Icon(
                                Icons.person,
                                size: 30,
                                color: Colors.grey,
                              ),
                            ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.userName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        request.userEmail,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color:
                              isRejected
                                  ? Colors.red.withOpacity(0.1)
                                  : Colors.orange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color:
                                isRejected
                                    ? Colors.red.withOpacity(0.3)
                                    : Colors.orange.withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isRejected
                                  ? Icons.cancel_outlined
                                  : Icons.pending,
                              size: 16,
                              color: isRejected ? Colors.red : Colors.orange,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              request.status.toUpperCase(),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: isRejected ? Colors.red : Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (!isRejected) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      icon: const Icon(Icons.check, size: 20),
                      onPressed:
                          _isLoading ? null : () => _showAcceptDialog(request),
                      label: const Text(
                        "Accept",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      icon: const Icon(Icons.close, size: 20),
                      onPressed:
                          _isLoading ? null : () => _showRejectDialog(request),
                      label: const Text(
                        "Reject",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showAcceptDialog(JoinRequestModel request) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.check, color: Colors.green, size: 24),
              ),
              const SizedBox(width: 12),
              const Text('Accept Request'),
            ],
          ),
          content: Text(
            'Are you sure you want to accept ${request.userName}\'s request to join this nook?',
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.of(context).pop();
                _acceptRequest(request);
              },
              child: const Text('Accept'),
            ),
          ],
        );
      },
    );
  }

  void _showRejectDialog(JoinRequestModel request) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.close, color: Colors.red, size: 24),
              ),
              const SizedBox(width: 12),
              const Text('Reject Request'),
            ],
          ),
          content: Text(
            'Are you sure you want to reject ${request.userName}\'s request to join this nook?',
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.of(context).pop();
                _rejectRequest(request);
              },
              child: const Text('Reject'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _acceptRequest(JoinRequestModel request) async {
    setState(() {
      _isLoading = true;
    });

    try {
      await acceptJoinRequest(
        nookDocID: request.nookID,
        userUID: request.userUID,
        joinRequestDocID: request.docID,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${request.userName} has been accepted successfully!',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        log(e.toString());
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Failed to accept request: ${e.toString()}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _rejectRequest(JoinRequestModel request) async {
    setState(() {
      _isLoading = true;
    });

    try {
      await rejectJoinRequest(joinRequestDocID: request.docID);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.cancel, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${request.userName}\'s request has been rejected.',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Failed to reject request: ${e.toString()}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}

Future<void> acceptJoinRequest({
  required String nookDocID,
  required String userUID,
  required String joinRequestDocID,
}) async {
  try {
    final nookRef = FirebaseFirestore.instance
        .collection('nook')
        .doc(nookDocID);
    final joinRequestRef = FirebaseFirestore.instance
        .collection('join_requests')
        .doc(joinRequestDocID);

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      // First, perform ALL reads
      final nookSnapshot = await transaction.get(nookRef);
      final joinReqSnap = await transaction.get(joinRequestRef);

      // Extract data from reads
      final data = nookSnapshot.data()!;
      final joinReqData = joinReqSnap.data() ?? <String, dynamic>{};
      final List<String> users = List<String>.from(data['users'] ?? []);

      if (!users.contains(userUID)) {
        users.add(userUID);
      }

      // Create participant model
      final now = DateTime.now();
      final participantModel = NookUserModel(
        userimage: (joinReqData['userImageURL'] as String?) ?? '',
        docID: userUID,
        nookID: nookDocID,
        nookName:
            (data['nookName'] as String?) ??
            (joinReqData['nookName'] as String? ?? ''),
        nookAdminUID: (data['createdBy'] as String?) ?? '',
        userUID: userUID,
        userEmail: (joinReqData['userEmail'] as String?) ?? '',
        userName: (joinReqData['userName'] as String?) ?? '',
        isNookAdmin: false,
        isNookManager: false,
        isProfessionalUser: false,
        isBlockedUser: false,
        isWarnedUser: false,
        isStaff: false,
        timeOfJoin: now,
      );

      // Then, perform ALL writes
      transaction.update(nookRef, {'users': users});

      final participantRef = nookRef.collection('participants').doc(userUID);
      transaction.set(participantRef, participantModel.toMap());

      // Also write to top-level `nook-participant` doc for fast lookups
      final topLevelDocId = '${nookDocID}_$userUID';
      final topLevelParticipantRef = FirebaseFirestore.instance
          .collection('nook-participant')
          .doc(topLevelDocId);
      transaction.set(
        topLevelParticipantRef,
        participantModel.copyWith(docID: topLevelDocId).toMap(),
      );

      // Update the join request status before deleting
      transaction.update(joinRequestRef, {'status': 'approved'});

      // Delete request after approval
      transaction.delete(joinRequestRef);
    });
  } on FirebaseException catch (e) {
    Fluttertoast.showToast(msg: e.message.toString());
    rethrow;
  }
}

Future<void> rejectJoinRequest({required String joinRequestDocID}) async {
  try {
    final joinRequestRef = FirebaseFirestore.instance
        .collection('join_requests')
        .doc(joinRequestDocID);

    await joinRequestRef.update({'status': 'rejected'});
  } on FirebaseException catch (e) {
    Fluttertoast.showToast(msg: e.message.toString());
    rethrow;
  }
}
