import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 4),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBF5FF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade100),
                ),
                child: const Icon(
                  Icons.phone_android_rounded,
                  color: Color(0xFF3B82F6),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'Mobile Application Development',
                  style: GoogleFonts.inter(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Timeline
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTimelineNode(
                  'Frameworks & Technologies',
                  [
                    _buildSkillChip('Flutter', devIcon: 'flutter/flutter-original.svg'),
                    _buildSkillChip('Dart', devIcon: 'dart/dart-original.svg'),
                    _buildSkillChip('HTML', devIcon: 'html5/html5-original.svg'),
                    _buildSkillChip('CSS', devIcon: 'css3/css3-original.svg'),
                    _buildSkillChip('JavaScript', devIcon: 'javascript/javascript-original.svg'),
                    _buildSkillChip('React JS', devIcon: 'react/react-original.svg'),
                    _buildSkillChip('Tailwind CSS', devIcon: 'tailwindcss/tailwindcss-original.svg'),
                  ],
                ),
                _buildTimelineNode(
                  'Plugins',
                  [
                    _buildSkillChip('Firebase', devIcon: 'firebase/firebase-plain.svg'),
                    _buildSkillChip('Google Map', icon: FontAwesomeIcons.mapLocationDot, iconColor: Colors.green),
                    _buildSkillChip('Notifications', icon: Icons.notifications, iconColor: Colors.amber),
                    _buildSkillChip('Localization', icon: Icons.language, iconColor: Colors.teal),
                    _buildSkillChip('Social Login', icon: Icons.login, iconColor: Colors.blue),
                  ],
                ),
                _buildTimelineNode(
                  'API Services',
                  [
                    _buildSkillChip('REST API', icon: Icons.api, iconColor: Colors.blueGrey),
                    _buildSkillChip('Socket', icon: Icons.cable, iconColor: Colors.black87),
                  ],
                ),
                _buildTimelineNode(
                  'State Management',
                  [
                    _buildSkillChip('Provider', icon: Icons.architecture_rounded, iconColor: Colors.lightBlue),
                    _buildSkillChip('BLoC Pattern', icon: Icons.view_comfy, iconColor: Colors.blueAccent),
                    _buildSkillChip('Riverpod', icon: Icons.water_drop, iconColor: Colors.blue.shade300),
                    _buildSkillChip('GetX', icon: Icons.all_inclusive, iconColor: Colors.purpleAccent),
                  ],
                ),
                _buildTimelineNode(
                  'Database',
                  [
                    _buildSkillChip('MongoDB', devIcon: 'mongodb/mongodb-original.svg'),
                    _buildSkillChip('PostgreSQL', devIcon: 'postgresql/postgresql-original.svg'),
                    _buildSkillChip('Firebase Firestore', devIcon: 'firebase/firebase-plain.svg'),
                    _buildSkillChip('Firebase Realtime', devIcon: 'firebase/firebase-plain.svg'),
                    _buildSkillChip('Hive', icon: Icons.hive, iconColor: Colors.orange.shade700),
                    _buildSkillChip('SQLite', devIcon: 'sqlite/sqlite-original.svg'),
                    _buildSkillChip('Neon', icon: Icons.electric_bolt, iconColor: Colors.cyan),
                  ],
                ),
                _buildTimelineNode(
                  'Deployment',
                  [
                    _buildSkillChip('Google Play Store', icon: FontAwesomeIcons.googlePlay, iconColor: const Color(0xFF414141)),
                    _buildSkillChip('Web', icon: Icons.web, iconColor: Colors.blueGrey),
                  ],
                ),
                _buildTimelineNode(
                  'Tools & Utilities',
                  [
                    _buildSkillChip('Android Studio', devIcon: 'androidstudio/androidstudio-original.svg'),
                    _buildSkillChip('VS Code', devIcon: 'vscode/vscode-original.svg'),
                    _buildSkillChip('Postman', icon: Icons.rocket_launch, iconColor: Colors.deepOrange),
                    _buildSkillChip('Antigravity', icon: Icons.auto_awesome, iconColor: Colors.indigoAccent),
                  ],
                ),
                _buildTimelineNode(
                  'Project Management',
                  [
                    _buildSkillChip('Slack', icon: FontAwesomeIcons.slack, iconColor: Colors.purple),
                    _buildSkillChip('Trello', icon: FontAwesomeIcons.trello, iconColor: Colors.blue),
                  ],
                ),
                _buildTimelineNode(
                  'Testing',
                  [
                    _buildSkillChip('Widget Test', icon: Icons.widgets, iconColor: Colors.blue),
                    _buildSkillChip('Unit Test', icon: Icons.code, iconColor: Colors.green),
                  ],
                ),
                _buildTimelineNode(
                  'Version Control',
                  [
                    _buildSkillChip('Git', devIcon: 'git/git-original.svg'),
                    _buildSkillChip('GitHub', devIcon: 'github/github-original.svg'),
                  ],
                ),
                _buildTimelineNode(
                  'UI/UX Designing',
                  [
                    _buildSkillChip('Figma', devIcon: 'figma/figma-original.svg'),
                    _buildSkillChip('Framer', devIcon: 'framer/framer-original.svg'),
                    _buildSkillChip('Canva', devIcon: 'canva/canva-original.svg'),
                  ],
                  isLast: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineNode(String title, List<Widget> items, {bool isLast = false}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Vertical line and dot
          SizedBox(
            width: 30,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                // The main vertical line
                Positioned(
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 2,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.grey.shade300,
                          isLast ? Colors.transparent : Colors.grey.shade300,
                        ],
                        stops: const [0.0, 1.0],
                      ),
                    ),
                  ),
                ),
                // The glowing dot
                Positioned(
                  top: 5, // align with the text vertically
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3B82F6),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF3B82F6).withOpacity(0.4),
                          blurRadius: 6,
                          spreadRadius: 1,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32.0, top: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1D4ED8),
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: items,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String name, {String? devIcon, IconData? icon, Color? iconColor}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (devIcon != null)
            SvgPicture.network(
              'https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/$devIcon',
              height: 18,
              width: 18,
              placeholderBuilder: (context) => const SizedBox(width: 18, height: 18),
            )
          else if (icon != null)
            Icon(
              icon,
              size: 18,
              color: iconColor ?? Colors.black87,
            ),
          const SizedBox(width: 8),
          Text(
            name,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),
    );
  }
}
