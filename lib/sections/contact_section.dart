import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  // ✅ Updated helper method (for Flutter Web & mobile)
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);

    // Works both on mobile and web
    if (!await launchUrl(
      uri,
      mode: LaunchMode.platformDefault,
      webOnlyWindowName: '_blank', // 👈 opens in a new browser tab
    )) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Get in Touch",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const Divider(),
        const SizedBox(height: 8),

        // 📧 Email
        ListTile(
          leading: const Icon(Icons.email),
          title: const Text("Uchedivine65@gmail.com"),
          onTap: () => _launchUrl("mailto:Uchedivine65@gmail.com"),
        ),

        // 🔗 LinkedIn
        ListTile(
          leading: const Icon(Icons.link),
          title: const Text("LinkedIn Profile"),
          subtitle: const Text("View my professional profile"),
          onTap: () => _launchUrl(
            "https://www.linkedin.com/in/uchechukwu-asogwa-3873b7209/",
          ),
        ),

        // 💻 GitHub
        ListTile(
          leading: const Icon(Icons.code),
          title: const Text("GitHub Profile"),
          subtitle: const Text("Explore my projects"),
          onTap: () => _launchUrl("https://github.com/Uchedivine"),
        ),
      ],
    );
  }
}
