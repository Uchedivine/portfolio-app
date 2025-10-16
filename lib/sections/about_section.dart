// lib/sections/about_section.dart
import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // To add an image, create an 'assets' folder and update pubspec.yaml
        // const Center(
        //   child: CircleAvatar(
        //     radius: 50,
        //     backgroundImage: AssetImage('assets/profile_pic.jpg'),
        //   ),
        // ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            "Uche Divine",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        Center(
          child: Text(
            " Web Developer | Mobile Developer",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          "About Me",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const Divider(),
        const SizedBox(height: 8),
        const Text(
          "I'm a passionate developer with a love for creating beautiful and functional web and mobile applications. I specialize in Laravel and Flutter, i enjoy turning complex problems into simple, elegant solutions. I'm always eager to learn new technologies and improve my craft.",
          style: TextStyle(fontSize: 16, height: 1.5),
        ),
      ],
    );
  }
}