import 'dart:async';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:just_audio/just_audio.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

import 'audio_record_page.dart';

class EditUserProfilePage extends StatefulWidget {
  final UserProfileModel? user;
  const EditUserProfilePage({super.key, required this.user});

  @override
  State<EditUserProfilePage> createState() => _EditUserProfilePageState();
}

class _EditUserProfilePageState extends State<EditUserProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late final UserProfileController _controller;

  // Form fields
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController ageGroupController;
  late TextEditingController genderController;
  late TextEditingController profession;
  late TextEditingController industryExperienceController;
  late TextEditingController postcodeController;
  bool offerSupport = false;

  File? _pickedImage;
  String? _imageUrl;
  bool _loading = false;
  String? _error;

  // Replace gender and age group with dropdowns
  final List<String> genderOptions = [
    'Male',
    'Female',
    'Other',
    'Prefer not to say',
  ];
  final List<String> ageGroupOptions = [
    'Under 18',
    '18-24',
    '25-34',
    '35-44',
    '45-54',
    '55-64',
    '65+',
    'Prefer not to say',
  ];
  String? selectedGender;
  String? selectedAgeGroup;

  late AudioPlayer _audioPlayer;
  bool _isAudioLoaded = false;
  bool _isPlaying = false;
  Duration _audioDuration = Duration.zero;
  Duration _audioPosition = Duration.zero;
  String? _localAudioFilePath;
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<PlayerState>? _playerStateSubscription;
  StreamSubscription<Duration?>? _durationSubscription;

  @override
  void initState() {
    super.initState();
    // Resolve controller safely in initState
    try {
      _controller = Get.find<UserProfileController>();
    } catch (_) {
      _controller = Get.put<UserProfileController>(UserProfileController());
    }
    final user = widget.user;
    firstNameController = TextEditingController(text: user?.firstName ?? '');
    lastNameController = TextEditingController(text: user?.lastName ?? '');
    emailController = TextEditingController(text: user?.emailId ?? '');
    phoneController = TextEditingController(text: user?.phoneNumber ?? '');
    ageGroupController = TextEditingController(text: user?.ageGroup ?? '');
    genderController = TextEditingController(text: user?.gender ?? '');
    profession = TextEditingController(text: user?.profession ?? '');
    industryExperienceController = TextEditingController(
      text: user?.industryExperience ?? '',
    );
    postcodeController = TextEditingController(
      text: user?.currentPostcode ?? '',
    );
    offerSupport = user?.offerSupport ?? false;
    _imageUrl = user?.userImageURL;
    selectedGender = user?.gender ?? genderOptions.first;
    selectedAgeGroup = user?.ageGroup ?? ageGroupOptions.first;
    _audioPlayer = AudioPlayer();
    _initAudio();
    _positionSubscription = _audioPlayer.positionStream.listen((pos) {
      if (mounted) {
        setState(() {
          _audioPosition = pos;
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
          _audioDuration = dur ?? Duration.zero;
        });
      }
    });
  }

  Future<void> _initAudio() async {
    final user = _controller.userProfile.value;
    final audioUrl = _localAudioFilePath ?? user?.recordingReference;
    if (audioUrl != null && audioUrl.isNotEmpty) {
      try {
        if (audioUrl.startsWith('/')) {
          await _audioPlayer.setFilePath(audioUrl);
        } else {
          await _audioPlayer.setUrl(audioUrl);
        }
        setState(() {
          _isAudioLoaded = true;
        });
      } catch (e) {
        setState(() {
          _isAudioLoaded = false;
        });
      }
    } else {
      setState(() {
        _isAudioLoaded = false;
      });
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    ageGroupController.dispose();
    genderController.dispose();
    profession.dispose();
    industryExperienceController.dispose();
    postcodeController.dispose();
    _positionSubscription?.cancel();
    _playerStateSubscription?.cancel();
    _durationSubscription?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _pickedImage = File(picked.path);
      });
    }
  }

  Future<String?> _uploadImage(File image) async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return null;
      final ref = FirebaseStorage.instance
          .ref()
          .child('ProfilePictures')
          .child('$uid-${DateTime.now().millisecondsSinceEpoch}.jpg');
      final uploadTask = await ref.putFile(image);
      return await uploadTask.ref.getDownloadURL();
    } catch (e) {
      setState(() {
        _error = 'Image upload failed: $e';
      });
      return null;
    }
  }

  Future<String?> _uploadAudioFile(String filePath) async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return null;
      final ref = FirebaseStorage.instance
          .ref()
          .child('ProfileAudio')
          .child('$uid-${DateTime.now().millisecondsSinceEpoch}.m4a');
      final uploadTask = await ref.putFile(File(filePath));
      return await uploadTask.ref.getDownloadURL();
    } catch (e) {
      setState(() {
        _error = 'Audio upload failed: $e';
      });
      return null;
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });

    String? imageUrl = _imageUrl;
    String? audioUrl = _controller.userProfile.value?.recordingReference;

    // Upload image if changed
    if (_pickedImage != null) {
      imageUrl = await _uploadImage(_pickedImage!);
      if (imageUrl == null) {
        setState(() {
          _loading = false;
        });
        return;
      }
    }

    // Upload audio if changed
    if (_localAudioFilePath != null) {
      audioUrl = await _uploadAudioFile(_localAudioFilePath!);
      if (audioUrl == null) {
        setState(() {
          _loading = false;
        });
        return;
      }
    }

    // Check if all required fields are filled
    final firstName = firstNameController.text.trim();
    final lastName = lastNameController.text.trim();
    final email = emailController.text.trim();
    final phone = phoneController.text.trim();
    final ageGroup = selectedAgeGroup;
    final gender = selectedGender;
    final professionText = profession.text.trim();
    final experience = industryExperienceController.text.trim();
    final postcode = postcodeController.text.trim();

    // Check if all fields have values
    final allFieldsFilled =
        firstName.isNotEmpty &&
        lastName.isNotEmpty &&
        email.isNotEmpty &&
        phone.isNotEmpty &&
        ageGroup != null &&
        ageGroup.isNotEmpty &&
        gender != null &&
        gender.isNotEmpty &&
        professionText.isNotEmpty &&
        experience.isNotEmpty &&
        postcode.isNotEmpty &&
        (imageUrl != null && imageUrl.isNotEmpty) &&
        (audioUrl != null && audioUrl.isNotEmpty);

    // Debug logging
    print('Profile completion check:');
    print('firstName: ${firstName.isNotEmpty}');
    print('lastName: ${lastName.isNotEmpty}');
    print('email: ${email.isNotEmpty}');
    print('phone: ${phone.isNotEmpty}');
    print('ageGroup: ${ageGroup != null && ageGroup.isNotEmpty}');
    print('gender: ${gender != null && gender.isNotEmpty}');
    print('profession: ${professionText.isNotEmpty}');
    print('experience: ${experience.isNotEmpty}');
    print('postcode: ${postcode.isNotEmpty}');
    print('imageUrl: ${imageUrl != null && imageUrl.isNotEmpty}');
    print('audioUrl: ${audioUrl != null && audioUrl.isNotEmpty}');
    print('allFieldsFilled: $allFieldsFilled');

    final data = {
      'firstName': firstName,
      'lastName': lastName,
      'emailId': email,
      'phoneNumber': phone,
      'ageGroup': ageGroup,
      'gender': gender,
      'profession': professionText,
      'industryExperience': experience,
      'currentPostcode': postcode,
      'offerSupport': offerSupport,
      'isProfileCompleted': allFieldsFilled,
      if (imageUrl != null) 'userImageURL': imageUrl,
      if (audioUrl != null) 'recordingReference': audioUrl,
    };

    try {
      await _controller.updateUserProfile(data);
      setState(() {
        _loading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully!')),
      );
      Navigator.of(context).pop();
    } catch (e) {
      setState(() {
        _loading = false;
        _error = 'Failed to update profile: $e';
      });
    }
  }

  Widget _buildAudioPlayer() {
    if (!_isAudioLoaded) {
      return const Text('No audio recorded yet.');
    }
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
              onPressed: () {
                if (_isPlaying) {
                  _audioPlayer.pause();
                } else {
                  _audioPlayer.play();
                }
              },
            ),
            Text(_formatDuration(_audioPosition)),
            const Text(' / '),
            Text(_formatDuration(_audioDuration)),
          ],
        ),
        Slider(
          value: _audioPosition.inMilliseconds.toDouble(),
          min: 0,
          max: _audioDuration.inMilliseconds.toDouble(),
          onChanged: (value) {
            _audioPlayer.seek(Duration(milliseconds: value.toInt()));
          },
        ),
      ],
    );
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (widget.user == null) {
      return const Scaffold(
        body: Center(child: Text('No user data available.')),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile'), centerTitle: true),
      body:
          _loading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 56,
                            backgroundImage:
                                _pickedImage != null
                                    ? FileImage(_pickedImage!)
                                    : (_imageUrl != null &&
                                        _imageUrl!.isNotEmpty)
                                    ? NetworkImage(_imageUrl!) as ImageProvider
                                    : const AssetImage('assets/selfie.png'),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: InkWell(
                              onTap: _pickImage,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: theme.primaryColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                                padding: const EdgeInsets.all(8),
                                child: const Icon(
                                  Icons.edit,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildTextField(
                        firstNameController,
                        'First Name',
                        Icons.person,
                        keyboardType: TextInputType.name,
                        validator: (v) => v!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        lastNameController,
                        'Last Name',
                        Icons.person_outline,
                        keyboardType: TextInputType.name,
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        emailController,
                        'Email',
                        Icons.email,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => v!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        phoneController,
                        'Phone Number',
                        Icons.phone,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 16),
                      // Age Group Dropdown
                      DropdownButtonFormField<String>(
                        dropdownColor: Colors.white,
                        value: selectedAgeGroup,
                        items:
                            ageGroupOptions
                                .map(
                                  (age) => DropdownMenuItem(
                                    value: age,
                                    child: Text(age),
                                  ),
                                )
                                .toList(),
                        onChanged:
                            (val) => setState(() => selectedAgeGroup = val),
                        decoration: inputDecorationStyle(hintText: 'Age Group'),
                      ),
                      const SizedBox(height: 16),
                      // Gender Dropdown
                      DropdownButtonFormField<String>(
                        dropdownColor: Colors.white,
                        value: selectedGender,
                        items:
                            genderOptions
                                .map(
                                  (gender) => DropdownMenuItem(
                                    value: gender,
                                    child: Text(gender),
                                  ),
                                )
                                .toList(),
                        onChanged:
                            (val) => setState(() => selectedGender = val),
                        decoration: inputDecorationStyle(hintText: 'Gender'),
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        profession,
                        'Desigantion',
                        Icons.work,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        industryExperienceController,
                        'Industry Experience',
                        Icons.work,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        postcodeController,
                        'Postcode',
                        Icons.location_on,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 16),

                      // Audio Player Section
                      Text(
                        'About Me (Audio)',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      _buildAudioPlayer(),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.mic),
                          label: const Text('Record/Update Audio'),
                          onPressed: () async {
                            final recordedFilePath = await Get.to(
                              () => AudioRecordPage(),
                            );
                            if (recordedFilePath != null &&
                                recordedFilePath is String) {
                              _localAudioFilePath = recordedFilePath;
                              await _audioPlayer.setFilePath(recordedFilePath);
                              setState(() {
                                _isAudioLoaded = true;
                              });
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (_error != null) ...[
                        const SizedBox(height: 16),
                        Text(
                          _error!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ],
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.save),
                          label: const Text('Save Changes'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            textStyle: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: _saveProfile,
                        ),
                      ),
                      SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,

    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: inputDecorationStyle(hintText: label),
      keyboardType: keyboardType,
      validator: validator,
    );
  }
}
