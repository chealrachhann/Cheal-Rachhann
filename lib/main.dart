import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Create CV with Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My CV'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      // Use Stack to put background image behind content
      body: Stack(
        children: [
          // Background Image
          SizedBox.expand(
            child: Image.asset(
              'assets/Background.jpg',
              fit: BoxFit.cover, // cover the entire screen
            ),
          ),
          // Main content with padding
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // Profile Header
                Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage:
                            const AssetImage('assets/rachhann.jpg'),
                        backgroundColor: Colors.grey[300],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'CHEAL Rachhann',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // white text for contrast
                          shadows: [
                            Shadow(
                                color: Colors.black54,
                                offset: Offset(1, 1),
                                blurRadius: 2)
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                // Buttons Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton(context, 'About Me', Icons.person),
                    _buildButton(context, 'Skills', Icons.build),
                    _buildButton(context, 'Languages', Icons.language),
                    _buildButton(context, 'Context', Icons.info),
                    _buildButton(context, 'Education', Icons.school),
                    _buildButton(context, 'Experience', Icons.work),
                  ],
                ),
                const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // BUTTON
  Widget _buildButton(BuildContext context, String text, IconData icon) {
    return OutlinedButton.icon(
      onPressed: () {
        _showMiniScene(context, text);
      },
      icon: Icon(icon, color: Colors.white),
      label: Text(text, style: const TextStyle(color: Colors.white)),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.white),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        backgroundColor: Colors.black26, // semi-transparent button
      ),
    );
  }

  // MINI SCENE (POPUP)
  void _showMiniScene(BuildContext context, String title) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              title == 'Context'
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Context about me:',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Phone: (+855) 68 379 841',
                          style: TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 5),
                        InkWell(
                          onTap: () async {
                            final Uri emailUri = Uri(
                              scheme: 'mailto',
                              path: 'rachhanncheal00@gmail.com',
                            );
                            if (await canLaunchUrl(emailUri)) {
                              launchUrl(emailUri);
                            }
                          },
                          child: const Text(
                            'Email: rachhanncheal00@gmail.com',
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.blue,
                                decoration: TextDecoration.underline),
                          ),
                        ),
                        const SizedBox(height: 5),
                        InkWell(
                          onTap: () async {
                            final Uri telegramUri =
                                Uri.parse('https://t.me/Auuuurachhann');
                            if (await canLaunchUrl(telegramUri)) {
                              launchUrl(telegramUri);
                            }
                          },
                          child: const Text(
                            'Telegram: t.me/Auuuurachhann',
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.blue,
                                decoration: TextDecoration.underline),
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Location: Phnom Penh, Cambodia',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    )
                  : Text(
                      _getContent(title),
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  // CONTENT FOR OTHER BUTTONS
  String _getContent(String title) {
    switch (title) {
      case 'About Me':
        return '''My name is CHEAL Rachhann.
I am a 4th year student in the Telecommunication and Network Engineering department at the Institute of Technology of Cambodia.''';
      case 'Skills':
        return '''My skills include:
- Configuring network devices (Cisco)
- Basic Programming (C/C++, Python)
- Microcontroller (Arduino)
- Microsoft Office
- Time Management''';
      case 'Languages':
        return ''' Languages I know:
- Khmer (Native)
- English (Pre-Intermediate)
- France (Beginner)''';
      case 'Education':
        return '''My education background:
- High School: Somdech Chea Sim Ampel High School, Svay Reing Province (2019 - 2022)
- University: Institute of Technology of Cambodia, Department of Telecommunication and Network Engineering (2022 - Present)''';
      case 'Experience':
        return '''My experience:
- Math teacher at Startup Cambodia (Feb 2023 - Nov 2023)
- Intern at Electric du Cambodge (Sep 2025 - Oct 2025)''';
      default:
        return '';
    }
  }
}
