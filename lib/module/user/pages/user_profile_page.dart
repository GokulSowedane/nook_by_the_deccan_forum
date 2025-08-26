import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:nook_by_the_deccan_forum/module/user/pages/edit_user_profile_page.dart';

import '../../../data/models/user/user_model.dart';

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  late AudioPlayer _audioPlayer;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _isPlaying = false;
  bool _isLoaded = false;

  UserProfileModel? user;
  bool _loading = true;
  String? _error;
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<PlayerState>? _playerStateSubscription;
  StreamSubscription<Duration?>? _durationSubscription;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _fetchUserProfile();
    _positionSubscription = _audioPlayer.positionStream.listen((pos) {
      if (mounted) {
        setState(() {
          _position = pos;
        });
      }
    });
    _playerStateSubscription = _audioPlayer.playerStateStream.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state.playing;
        });
      }
    });
    _durationSubscription = _audioPlayer.durationStream.listen((dur) {
      if (mounted) {
        setState(() {
          _duration = dur ?? Duration.zero;
        });
      }
    });
  }

  Future<void> _fetchUserProfile() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        setState(() {
          _error = 'User not logged in.';
          _loading = false;
        });
        return;
      }
      final doc =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(currentUser.uid)
              .get();
      if (!doc.exists) {
        setState(() {
          _error = 'User data not found.';
          _loading = false;
        });
        return;
      }
      user = UserProfileModel.fromMap(doc.data()!);
      await _initAudio();
      setState(() {
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load user data: $e';
        _loading = false;
      });
    }
  }

  Future<void> _refreshProfile() async {
    await _fetchUserProfile();
  }

  Future<void> _initAudio() async {
    try {
      final ref = user?.recordingReference;
      if (ref != null && ref.isNotEmpty) {
        if (ref.startsWith('http')) {
          // Network audio (e.g., Firebase Storage URL)
          await _audioPlayer.setUrl(ref);
          setState(() {
            _isLoaded = true;
          });
        } else {
          // Local asset
          await _audioPlayer.setAsset(ref);
          setState(() {
            _isLoaded = true;
          });
        }
      } else {
        // No audio reference available
        setState(() {
          _isLoaded = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoaded = false;
      });
    }
  }

  @override
  void dispose() {
    _positionSubscription?.cancel();
    _playerStateSubscription?.cancel();
    _durationSubscription?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_error != null) {
      return Scaffold(body: Center(child: Text(_error!)));
    }
    if (user == null) {
      return const Scaffold(body: Center(child: Text('No user data found.')));
    }
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          // Header background
          Container(
            height: 260,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4F8FFF), Color(0xFF6DC8F3)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
          ),
          // Main content
          RefreshIndicator(
            onRefresh: _refreshProfile,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  // Profile image with border and shadow
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                        border: Border.all(color: Colors.white, width: 4),
                      ),
                      child: CircleAvatar(
                        radius: 60,
                        backgroundImage:
                            (user!.userImageURL != null &&
                                    user!.userImageURL!.isNotEmpty)
                                ? NetworkImage(user!.userImageURL!)
                                : null,
                        backgroundColor: Colors.grey[300],
                        child:
                            (user!.userImageURL == null ||
                                    user!.userImageURL!.isEmpty)
                                ? const Icon(
                                  Icons.person,
                                  size: 60,
                                  color: Colors.white70,
                                )
                                : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Name
                  Text(
                    '${user!.firstName ?? ''} ${user!.lastName ?? ''}',
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Profession/Industry Experience
                  Text(
                    user!.emailId ?? '-',
                    style: const TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  // Profile complete badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color:
                              (user!.isProfileCompleted ?? false)
                                  ? Colors.green[100]
                                  : Colors.red[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              (user!.isProfileCompleted ?? false)
                                  ? Icons.check_circle
                                  : Icons.error,
                              color:
                                  (user!.isProfileCompleted ?? false)
                                      ? Colors.green
                                      : Colors.red,
                              size: 18,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              (user!.isProfileCompleted ?? false)
                                  ? 'Profile Complete'
                                  : 'Profile Incomplete',
                              style: TextStyle(
                                color:
                                    (user!.isProfileCompleted ?? false)
                                        ? Colors.green[800]
                                        : Colors.red[800],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (user!.profileCompletedPercentage != null)
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '${user!.profileCompletedPercentage}% completed',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Edit Profile Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4F8FFF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          elevation: 2,
                        ),
                        onPressed: () async {
                          await Get.to(() => EditUserProfilePage(user: user));
                          // Refresh profile data when returning from edit page
                          await _refreshProfile();
                        },
                        icon: const Icon(Icons.edit, color: Colors.white),
                        label: const Text(
                          'Edit Profile',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // User details card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 18,
                          horizontal: 18,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildUserDetailRow(
                              Icons.email,
                              'Email',
                              user!.emailId,
                            ),
                            _divider(),
                            _buildUserDetailRow(
                              Icons.phone,
                              'Phone',
                              user!.phoneNumber,
                            ),
                            _divider(),
                            _buildUserDetailRow(
                              Icons.cake,
                              'Age Group',
                              user!.ageGroup,
                            ),
                            _divider(),
                            _buildUserDetailRow(
                              Icons.person,
                              'Gender',
                              user!.gender,
                            ),
                            _divider(),
                            _buildUserDetailRow(
                              Icons.pin,
                              'Pin Code',
                              user!.currentPostcode,
                            ),
                            //     _divider(),
                            // _buildUserDetailRow(
                            //   Icons.calendar_today,
                            //   'Profession',
                            //   user!.profileCreatedTime != null
                            //       ? user!.profileCreatedTime!
                            //           .toLocal()
                            //           .toString()
                            //           .split(' ')[0]
                            //       : null,
                            // ),
                            _divider(),
                            _buildUserDetailRow(
                              Icons.lightbulb,
                              'Profession',
                              user!.profession,
                            ),
                            _divider(),
                            _buildUserDetailRow(
                              Icons.countertops,
                              'Experience',
                              user!.industryExperience,
                            ),
                            // _buildUserDetailRow(
                            //   Icons.lightbulb,
                            //   'Reasons to Join',
                            //   user!.reasonToJoin?.join(', '),
                            // ),
                            // _divider(),
                            // _buildUserDetailRow(
                            //   Icons.event,
                            //   'Interested Event Types',
                            //   user!.interestedEvenType?.join(', '),
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // About Me (Voice) card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'About Me (Voice)',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 12),
                            _isLoaded
                                ? Row(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF4F8FFF),
                                        shape: BoxShape.circle,
                                      ),
                                      child: IconButton(
                                        icon: Icon(
                                          _isPlaying
                                              ? Icons.pause
                                              : Icons.play_arrow,
                                          color: Colors.white,
                                        ),
                                        onPressed: () async {
                                          if (_isPlaying) {
                                            await _audioPlayer.pause();
                                          } else {
                                            await _audioPlayer.play();
                                          }
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SliderTheme(
                                            data: SliderTheme.of(
                                              context,
                                            ).copyWith(
                                              trackHeight: 4,
                                              thumbShape:
                                                  const RoundSliderThumbShape(
                                                    enabledThumbRadius: 7,
                                                  ),
                                              overlayShape:
                                                  const RoundSliderOverlayShape(
                                                    overlayRadius: 14,
                                                  ),
                                            ),
                                            child: Slider(
                                              min: 0,
                                              max:
                                                  _duration.inMilliseconds
                                                      .toDouble(),
                                              value:
                                                  _position.inMilliseconds
                                                      .clamp(
                                                        0,
                                                        _duration
                                                            .inMilliseconds,
                                                      )
                                                      .toDouble(),
                                              onChanged: (value) async {
                                                final seekTo = Duration(
                                                  milliseconds: value.toInt(),
                                                );
                                                await _audioPlayer.seek(seekTo);
                                              },
                                              activeColor: const Color(
                                                0xFF4F8FFF,
                                              ),
                                              inactiveColor: Colors.blue[100],
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                _formatDuration(_position),
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black54,
                                                ),
                                              ),
                                              Text(
                                                _formatDuration(_duration),
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black54,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "Voice recording about the user (1 min)",
                                            style: TextStyle(
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                                : Row(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey[400],
                                        shape: BoxShape.circle,
                                      ),
                                      child: const IconButton(
                                        icon: Icon(
                                          Icons.mic_off,
                                          color: Colors.white,
                                        ),
                                        onPressed: null,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 4,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[300],
                                              borderRadius:
                                                  BorderRadius.circular(2),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "Audio not available",
                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 14,
                                              fontStyle: FontStyle.italic,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          const Text(
                                            "No voice recording uploaded",
                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          // AppBar overlay
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 48), // For symmetry
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for displaying rows with icons
  Widget _buildUserDetailRow(IconData icon, String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF4F8FFF), size: 22),
          const SizedBox(width: 14),
          SizedBox(
            width: 140,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ),
          Expanded(
            child: Text(
              value ?? '-',
              style: const TextStyle(fontSize: 15),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return const Divider(height: 1, thickness: 0.7, color: Colors.grey);
  }
}
