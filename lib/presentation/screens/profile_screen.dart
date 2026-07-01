import 'package:flutter/material.dart';
import '../widgets/profile_card.dart';
import '../widgets/contact_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensuring the layout is responsive on smaller devices using SingleChildScrollView
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.5),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                ProfileCard(),
                SizedBox(height: 32), // Elegant, explicit spacing
                ContactButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
