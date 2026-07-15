import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data';

void main() {
  runApp(const StudentProfileApp());
}

class StudentProfileApp extends StatelessWidget {
  const StudentProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Profile',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFE2E8F0), // Light Slate background
        primaryColor: const Color(0xFF1A365D), // Deep Oxford Blue
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A365D), // Deep Oxford Blue
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const StudentProfileScreen(),
    );
  }
}

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  Uint8List? _imageBytes;
  final ImagePicker _picker = ImagePicker();

  String _name = 'Ayesha Zafar';
  String _aboutMe =
      'A graduate BSCS student with a strong background in web development and React Native. I recently developed a mobile application as a Final Year Project using React Native Expo, TypeScript, Firebase, and Firestore. I am currently expanding my cross-platform mobile architecture skills by mastering Flutter and Dart.';

  Future<void> _pickImage() async {
    final XFile? pickedFile =
    await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _imageBytes = bytes;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Profile picture updated successfully!', style: TextStyle(color: Colors.white)),
            backgroundColor: const Color(0xFF2B6CB0), // Vibrant Cobalt Blue
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    }
  }

  Future<void> _navigateToEditScreen() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(
          currentName: _name,
          currentAboutMe: _aboutMe,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        _name = result['name'];
        _aboutMe = result['aboutMe'];
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Profile details saved!', style: TextStyle(color: Colors.white)),
            backgroundColor: const Color(0xFF2B6CB0),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Student Profile',
          style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.5),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFBEE3F8), width: 3), // Ice blue border
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundImage: _imageBytes != null
                          ? MemoryImage(_imageBytes!) as ImageProvider
                          : const NetworkImage(
                          'https://ui-avatars.com/api/?name=Ayesha+Zafar&size=256&background=1A365D&color=F1F5F9'),
                      backgroundColor: Colors.transparent,
                    ),
                  ),
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2B6CB0), // Vibrant Cobalt Blue Camera Button
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFFF1F5F9), width: 3), // Matched to new card color
                      ),
                      child: const Icon(Icons.camera_alt,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Text(
                _name,
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748)), // Deep Charcoal Text
              ),
              const SizedBox(height: 24),

              // Academic Details Box
              _buildPremiumCard(
                child: Column(
                  children: [
                    _buildInfoRow(Icons.account_balance,
                        'University: Capital University of Science and Technology, Islamabad'),
                    const Divider(height: 24, thickness: 1, color: Color(0xFFCBD5E1)),
                    _buildInfoRow(Icons.computer, 'Department: Computer Science'),
                    const Divider(height: 24, thickness: 1, color: Color(0xFFCBD5E1)),
                    _buildInfoRow(Icons.school, 'Semester: Graduate'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Contact Details Box
              _buildPremiumCard(
                child: Column(
                  children: [
                    _buildInfoRow(Icons.email_outlined, 'ayeshazafar594@gmail.com'),
                    const SizedBox(height: 16),
                    _buildInfoRow(Icons.phone_outlined, '+92 324 5423290'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // About Me Box
              _buildPremiumCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.person_pin, color: Color(0xFF2B6CB0), size: 24),
                        SizedBox(width: 10),
                        Text(
                          'About Me',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2D3748)
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24, thickness: 1, color: Color(0xFFCBD5E1)),
                    Text(
                      _aboutMe,
                      style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xFF4A5568), // Crisp reading text
                          height: 1.6,
                          letterSpacing: 0.2),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: _navigateToEditScreen,
                  icon: const Icon(Icons.edit, size: 22, color: Colors.white),
                  label: const Text('Edit Profile', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A365D), // Deep Oxford Blue Button
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    shadowColor: const Color(0xFF1A365D).withOpacity(0.4),
                    textStyle: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Premium cards using the new "Soft Frost" color instead of pure white
  Widget _buildPremiumCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9), // Soft Frost (Pale grayish-blue)
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A365D).withOpacity(0.08),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: const Color(0xFF2B6CB0), size: 24), // Vibrant Cobalt Icons
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
                fontSize: 15, color: Color(0xFF4A5568), height: 1.4),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// EDIT PROFILE SCREEN
// ============================================================================
class EditProfileScreen extends StatefulWidget {
  final String currentName;
  final String currentAboutMe;

  const EditProfileScreen({
    super.key,
    required this.currentName,
    required this.currentAboutMe,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _aboutController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentName);
    _aboutController = TextEditingController(text: widget.currentAboutMe);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E8F0), // Matches new background
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: const Color(0xFF1A365D),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Update Your Details',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D3748)),
            ),
            const SizedBox(height: 24),

            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Full Name',
                fillColor: const Color(0xFFF1F5F9), // Soft Frost
                filled: true,
                prefixIcon: const Icon(Icons.person, color: Color(0xFF2B6CB0)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF2B6CB0), width: 2),
                ),
              ),
            ),
            const SizedBox(height: 24),

            TextField(
              controller: _aboutController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'About Me',
                fillColor: const Color(0xFFF1F5F9), // Soft Frost
                filled: true,
                alignLabelWithHint: true,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF2B6CB0), width: 2),
                ),
              ),
            ),
            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, {
                    'name': _nameController.text,
                    'aboutMe': _aboutController.text,
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A365D), // Deep Oxford Blue
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                child: const Text(
                  'Save Changes',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}