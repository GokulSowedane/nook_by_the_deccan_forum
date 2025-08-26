import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/controller/industry_professional_management_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/view/create_professional_account_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/view/profeesionals_dash_board_page.dart';

class IndustryProfessionalsMainPage extends StatefulWidget {
  const IndustryProfessionalsMainPage({super.key});

  @override
  State<IndustryProfessionalsMainPage> createState() =>
      _IndustryProfessionalsMainPageState();
}

class _IndustryProfessionalsMainPageState
    extends State<IndustryProfessionalsMainPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  String? _currentlyPlayingId;
  bool _isPlaying = false;
  late final IndustryProfessionalManagementController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<IndustryProfessionalManagementController>();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _toggleAudio(String recordingUrl, String userId) async {
    if (_currentlyPlayingId == userId && _isPlaying) {
      await _audioPlayer.pause();
      setState(() {
        _isPlaying = false;
      });
    } else {
      if (_currentlyPlayingId != userId) {
        await _audioPlayer.stop();
        await _audioPlayer.setUrl(recordingUrl);
      }
      await _audioPlayer.play();
      setState(() {
        _currentlyPlayingId = userId;
        _isPlaying = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_controller.isLoading.value) {
        return Scaffold(body: const Center(child: CircularProgressIndicator()));
      }

      if (_controller.error.value.isNotEmpty) {
        return Scaffold(
          body: Center(child: Text('Error: ${_controller.error.value}')),
        );
      }
      if (_controller.professionals.isEmpty) {
        return Scaffold(
          appBar: AppBar(title: Text('Industry Professional')),
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: ColorConstant.nookBlue,
            foregroundColor: Colors.white,
            onPressed: () {
              Get.to(() => CreateProfessionalAccountPage());
            },
            label: const Text('create a Professional account'),
            icon: const Icon(Icons.add),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.person_search, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                const Text(
                  'You are not a professional yet',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Create a professional account to get started',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        );
      }
      if (_controller.professionals.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person_search, size: 64, color: Colors.grey),
              const SizedBox(height: 16),
              const Text(
                'No Industry Professionals Yet',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Be the first to join as a professional!',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        );
      }
      return Scaffold(
        appBar: AppBar(
          title: const Text('Industry Professionals'),
          elevation: 0,
          actions: [
            // IconButton(
            //   onPressed: () {
            //     Get.to(() => IndustyProfessionalChatPage());
            //   },
            //   icon: const Icon(Icons.chat),
            // ),
          ],
        ),
        floatingActionButton:
            _controller.professionals.isEmpty
                ? FloatingActionButton.extended(
                  onPressed: () {
                    Get.to(() => CreateProfessionalAccountPage());
                  },
                  label: const Text('Become a Professional'),
                  icon: const Icon(Icons.add),
                )
                : null,
        body: RefreshIndicator(
          onRefresh: _controller.refreshProfessionals,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _controller.professionals.length,
            itemBuilder: (context, index) {
              final professional = _controller.professionals[index];

              return Column(
                children: [
                  // Professional's Card
                  Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header with profile image and basic info
                        ListTile(
                          leading: CircleAvatar(
                            radius: 30,
                            backgroundImage:
                                professional.profilePictureUrl != null
                                    ? CachedNetworkImageProvider(
                                      professional.profilePictureUrl!,
                                    )
                                    : null,
                            child:
                                professional.profilePictureUrl == null
                                    ? const Icon(Icons.person)
                                    : null,
                          ),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  professional.fullName,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              if (!professional.isVerified)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.shade100,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    'Pending',
                                    style: TextStyle(
                                      color: Colors.orange.shade900,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              if (professional.isVerified &&
                                  !professional.isActive)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade100,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    'Inactive',
                                    style: TextStyle(
                                      color: Colors.red.shade900,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                professional.profession,
                                style: const TextStyle(color: Colors.blue),
                              ),
                              Text(
                                '${professional.designation} at ${professional.company}',
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),

                        // Experience and Bio
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Experience',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text('${professional.yearsOfExperience} years'),
                              if (professional.bio != null) ...[
                                const SizedBox(height: 16),
                                const Text(
                                  'Bio',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(professional.bio!),
                              ],
                            ],
                          ),
                        ),

                        // Expertise
                        if (professional.expertise != null &&
                            professional.expertise!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Expertise',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children:
                                      professional.expertise!
                                          .map(
                                            (expertise) => Chip(
                                              label: Text(expertise),
                                              backgroundColor:
                                                  Colors.blue.shade50,
                                            ),
                                          )
                                          .toList(),
                                ),
                              ],
                            ),
                          ),

                        // Certifications
                        if (professional.certifications != null &&
                            professional.certifications!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Certifications',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount:
                                      professional.certifications!.length,
                                  itemBuilder: (context, index) {
                                    return Card(
                                      margin: const EdgeInsets.only(bottom: 8),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Certification ${index + 1}',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              child: Image.network(
                                                professional
                                                    .certifications![index],
                                                width: double.infinity,
                                                height: 200,
                                                fit: BoxFit.cover,
                                                errorBuilder: (
                                                  context,
                                                  error,
                                                  stackTrace,
                                                ) {
                                                  return Container(
                                                    width: double.infinity,
                                                    height: 200,
                                                    color: Colors.grey.shade200,
                                                    child: const Center(
                                                      child: Icon(
                                                        Icons.error,
                                                        color: Colors.grey,
                                                        size: 40,
                                                      ),
                                                    ),
                                                  );
                                                },
                                                loadingBuilder: (
                                                  context,
                                                  child,
                                                  loadingProgress,
                                                ) {
                                                  if (loadingProgress == null)
                                                    return child;
                                                  return Container(
                                                    width: double.infinity,
                                                    height: 200,
                                                    color: Colors.grey.shade100,
                                                    child: const Center(
                                                      child:
                                                          CircularProgressIndicator(),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),

                        // Contact Information
                        if (professional.isVerified && professional.isActive)
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Contact Information',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                ListTile(
                                  leading: const Icon(Icons.email),
                                  title: Text(professional.email),
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                ),
                                ListTile(
                                  leading: const Icon(Icons.phone),
                                  title: Text(professional.phoneNumber),
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  // Assigned Task Section - Only show if professional is active
                  if (professional.isActive)
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(() => ProfeesionalsDashBoardPage());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorConstant.nookBlue,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "Assigned Tasks",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      );
    });
  }
}
