import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../theme/fb_theme.dart';
import '../widgets/post_widget.dart';
import '../utils/utils.dart';
import '../services/supabase_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final authService = SupabaseService();
  File? _profileImage;
  File? _coverImage;
  final _picker = ImagePicker();

  Future<void> _pickImage(bool isProfile) async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          if (isProfile) {
            _profileImage = File(pickedFile.path);
          } else {
            _coverImage = File(pickedFile.path);
          }
        });
        if (mounted) Utils.showSuccess(context, 'Photo updated localy!');
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error picking image: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = authService.currentUser;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(color: Colors.black, fontSize: 18)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              await authService.signOut();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              GestureDetector(
                onTap: () => _pickImage(false),
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    image: _coverImage != null 
                      ? DecorationImage(image: FileImage(_coverImage!), fit: BoxFit.cover)
                      : null,
                  ),
                  child: _coverImage == null 
                    ? const Center(child: Icon(Icons.camera_alt, color: Colors.grey))
                    : null,
                ),
              ),
              Positioned(
                bottom: -60,
                child: GestureDetector(
                  onTap: () => _pickImage(true),
                  child: CircleAvatar(
                    radius: 85,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 80,
                      backgroundColor: Colors.grey[200],
                      backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
                      child: _profileImage == null 
                        ? const Icon(Icons.add_a_photo, size: 40, color: FacebookTheme.fbDarkGrey)
                        : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 70),
          Center(
            child: Column(
              children: [
                Text(
                  user?.userMetadata?['full_name'] ?? 'Rubik Hasan',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  user?.email ?? 'mockdata@example.com',
                  style: const TextStyle(color: FacebookTheme.fbDarkGrey, fontSize: 16),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Utils.showFeatureNotImplemented(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: FacebookTheme.fbBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_circle),
                        SizedBox(width: 8),
                        Text('Add to Story'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: IconButton(
                    onPressed: () => Utils.showFeatureNotImplemented(context),
                    icon: const Icon(Icons.more_horiz),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 40),
          const PostWidget(
            userName: 'Rubik Hasan',
            userAvatar: 'https://i.pravatar.cc/150?u=me',
            timeAgo: 'Just now',
            content: 'I just updated my profile with real photo upload support! Try clicking my profile or cover photo.',
          ),
        ],
      ),
    );
  }
}
