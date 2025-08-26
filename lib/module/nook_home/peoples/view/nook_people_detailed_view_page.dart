import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';

class NookPeopleDetailedViewPage extends StatefulWidget {
  final UserProfileModel user;
  const NookPeopleDetailedViewPage({super.key, required this.user});

  @override
  State<NookPeopleDetailedViewPage> createState() =>
      _NookPeopleDetailedViewPageState();
}

class _NookPeopleDetailedViewPageState
    extends State<NookPeopleDetailedViewPage> {
  late AudioPlayer _audioPlayer;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _isPlaying = false;
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _initAudio();
    _audioPlayer.positionStream.listen((pos) {
      setState(() {
        _position = pos;
      });
    });
    _audioPlayer.playerStateStream.listen((state) {
      setState(() {
        _isPlaying = state.playing;
      });
    });
    _audioPlayer.durationStream.listen((dur) {
      setState(() {
        _duration = dur ?? Duration.zero;
      });
    });
  }

  Future<void> _initAudio() async {
    try {
      final ref = widget.user.recordingReference;
      if (ref != null && ref.isNotEmpty) {
        if (ref.startsWith('http')) {
          await _audioPlayer.setUrl(ref);
        } else {
          await _audioPlayer.setAsset(ref);
        }
        setState(() {
          _isLoaded = true;
        });
      } else {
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
    final user = widget.user;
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
          SingleChildScrollView(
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
                          (user.userImageURL != null &&
                                  user.userImageURL!.isNotEmpty)
                              ? NetworkImage(user.userImageURL!)
                              : null,
                      backgroundColor: Colors.grey[300],
                      child:
                          (user.userImageURL == null ||
                                  user.userImageURL!.isEmpty)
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
                  '${user.firstName ?? ''} ${user.lastName ?? ''}',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 4),
                // Profession/Industry Experience
                Text(
                  user.emailId ?? '-',
                  style: const TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 24),

                // Chat but const SizedBox(height: 24),ton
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
                            user.emailId,
                          ),
                          _divider(),
                          _buildUserDetailRow(
                            Icons.phone,
                            'Phone',
                            user.phoneNumber,
                          ),
                          _divider(),
                          _buildUserDetailRow(
                            Icons.cake,
                            'Age Group',
                            user.ageGroup,
                          ),
                          _divider(),
                          _buildUserDetailRow(
                            Icons.person,
                            'Gender',
                            user.gender,
                          ),
                          _divider(),
                          _buildUserDetailRow(
                            Icons.pin,
                            'Pin Code',
                            user.currentPostcode,
                          ),
                          _divider(),
                          _buildUserDetailRow(
                            Icons.lightbulb,
                            'Profession',
                            user.profession,
                          ),
                          _divider(),
                          _buildUserDetailRow(
                            Icons.countertops,
                            'Experience',
                            user.industryExperience,
                          ),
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
                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF4F8FFF),
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  icon: Icon(
                                    _isPlaying ? Icons.pause : Icons.play_arrow,
                                    color: Colors.white,
                                  ),
                                  onPressed:
                                      _isLoaded
                                          ? () async {
                                            if (_isPlaying) {
                                              await _audioPlayer.pause();
                                            } else {
                                              await _audioPlayer.play();
                                            }
                                          }
                                          : null,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SliderTheme(
                                      data: SliderTheme.of(context).copyWith(
                                        trackHeight: 4,
                                        thumbShape: const RoundSliderThumbShape(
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
                                            _duration.inMilliseconds.toDouble(),
                                        value:
                                            _position.inMilliseconds
                                                .clamp(
                                                  0,
                                                  _duration.inMilliseconds,
                                                )
                                                .toDouble(),
                                        onChanged: (value) async {
                                          final seekTo = Duration(
                                            milliseconds: value.toInt(),
                                          );
                                          await _audioPlayer.seek(seekTo);
                                        },
                                        activeColor: const Color(0xFF4F8FFF),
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
                                      style: TextStyle(color: Colors.black54),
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
                const SizedBox(height: 40),

                const SizedBox(height: 40),
              ],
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
