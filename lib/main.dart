import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // The new package we installed
import 'dart:typed_data'; // Needed to read image data safely on Web & Mobile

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
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const StudentProfileScreen(),
    );
  }
}

// --------------------------------------------------------------------------
// UPGRADE: Changed to StatefulWidget so the screen can "remember" the image
// --------------------------------------------------------------------------
class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  // Variable to store the selected image data
  Uint8List? _imageBytes;
  final ImagePicker _picker = ImagePicker();

  // Function to open gallery and pick an image
  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      // Read as bytes (This works perfectly on Web, Android, and iOS without errors)
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _imageBytes = bytes; // Update the UI with the new image
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Student Profile',
          style: TextStyle(fontWeight: FontWeight.w600),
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

              // ----------------------------------------------------------
              // UPGRADE: Interactive Profile Picture with Camera Badge
              // ----------------------------------------------------------
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.teal.shade200, width: 3),
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      // If an image is selected, show it. Otherwise, show the placeholder.
                      backgroundImage: _imageBytes != null
                          ? MemoryImage(_imageBytes!) as ImageProvider
                          : const NetworkImage('https://ui-avatars.com/api/?name=Ayesha+Zafar&size=256&background=0D8ABC&color=fff'),
                      backgroundColor: Colors.transparent,
                    ),
                  ),

                  // The clickable Camera Icon Badge
                  GestureDetector(
                    onTap: _pickImage, // Triggers the image picker function
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Full Name
              const Text(
                'Ayesha Zafar',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 24),

              // Academic Details
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 15,
                      spreadRadius: 2,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildInfoRow(Icons.account_balance, 'University: Capital University of Science and Technology, Islamabad'),
                    const Divider(height: 24, thickness: 1, color: Colors.black12),
                    _buildInfoRow(Icons.computer, 'Department: Computer Science'),
                    const Divider(height: 24, thickness: 1, color: Colors.black12),
                    _buildInfoRow(Icons.school, 'Semester: Graduate'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Contact Details
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 15,
                      spreadRadius: 2,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildInfoRow(Icons.email_outlined, 'ayeshazafar594@gmail.com'),
                    const SizedBox(height: 16),
                    _buildInfoRow(Icons.phone_outlined, '+92 324 5423290'),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // About Me
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'About Me',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'A graduate BSCS student with a strong background in web development and React Native. I recently developed a mobile application as a Final Year Project using React Native Expo, TypeScript, Firebase, and Firestore. I am currently expanding my cross-platform mobile architecture skills by mastering Flutter and Dart.',
                style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.5, letterSpacing: 0.2),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 40),

              // Edit Profile Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                    );
                  },
                  icon: const Icon(Icons.edit, size: 22),
                  label: const Text('Edit Profile'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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

  // Reusable Row widget
  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.teal, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.4),
          ),
        ),
      ],
    );
  }
}

// Dummy Edit Profile Screen
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.construction, size: 80, color: Colors.grey),
            const SizedBox(height: 16),
            const Text(
              'Edit Profile Settings',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'This screen would contain text fields\nto update user data.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}