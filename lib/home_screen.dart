import 'package:flutter/material.dart';

import 'about_section.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'skills_section.dart';
import 'experience_section.dart';
import 'projects_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  String _activeSection = 'Home';

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Column(
        children: [
          NavBar(
            activeSection: _activeSection,
            onHomeTap: () {
              setState(() => _activeSection = 'Home');
              if (_homeKey.currentContext != null) {
                Scrollable.ensureVisible(
                  _homeKey.currentContext!,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              }
            },
            onAboutTap: () {
              setState(() => _activeSection = 'About');
              if (_aboutKey.currentContext != null) {
                Scrollable.ensureVisible(
                  _aboutKey.currentContext!,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              }
            },
            onSkillsTap: () {
              setState(() => _activeSection = 'Skills');
              if (_skillsKey.currentContext != null) {
                Scrollable.ensureVisible(
                  _skillsKey.currentContext!,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              }
            },
            onExperienceTap: () {
              setState(() => _activeSection = 'Experience');
              if (_experienceKey.currentContext != null) {
                Scrollable.ensureVisible(
                  _experienceKey.currentContext!,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              }
            },
            onProjectsTap: () {
              setState(() => _activeSection = 'Projects');
              if (_projectsKey.currentContext != null) {
                Scrollable.ensureVisible(
                  _projectsKey.currentContext!,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              }
            },
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    key: _homeKey,
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 20 : MediaQuery.of(context).size.width * 0.12,
                      vertical: 40,
                    ),
              child: Column(
                children: [
                  isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildIntroCard(context, isMobile: true),
                            const SizedBox(height: 20),
                            AspectRatio(
                              aspectRatio: 1,
                              child: _buildImageCard(),
                            ),
                          ],
                        )
                      : LayoutBuilder(
                          builder: (context, constraints) {
                            double leftWidth = (constraints.maxWidth - 30) * 0.7;
                            double rightWidth = (constraints.maxWidth - 30) * 0.3;
                            return IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SizedBox(
                                    width: leftWidth,
                                    child: _buildIntroCard(context, isMobile: false),
                                  ),
                                  const SizedBox(width: 30),
                                  SizedBox(
                                    width: rightWidth,
                                    child: _buildImageCard(),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                  const SizedBox(height: 60),
                  AboutSection(key: _aboutKey),
                  const SizedBox(height: 100),
                  // ── Skills title ──────────────────────────────────────────
                  _sectionTitle(
                    icon: Icons.lightbulb_outline,
                    label: 'Skills',
                    key: _skillsKey,
                  ),
                  const SizedBox(height: 40),
                  SkillsSection(),
                  const SizedBox(height: 100),
                  // ── Experience title ──────────────────────────────────────
                  _sectionTitle(
                    icon: Icons.work_outline,
                    label: 'Experience',
                    key: _experienceKey,
                  ),
                  const SizedBox(height: 40),
                  ExperienceSection(),
                  const SizedBox(height: 100),
                  // ── Projects title ──────────────────────────────────────────
                  _sectionTitle(
                    icon: Icons.rocket_launch_outlined,
                    label: 'Projects',
                    key: _projectsKey,
                  ),
                  const SizedBox(height: 40),
                  ProjectsSection(),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    ),
        ],
      ),
    );
  }

  Widget _buildIntroCard(BuildContext context, {bool isMobile = false}) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 30,
        vertical: isMobile ? 16 : 24,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, 4),
            blurRadius: 20,
          ),
        ],
      ),
      child: Center(
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
            'Hi, I am',
            style: GoogleFonts.inter(
              fontSize: 36,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          RichText(
            text: TextSpan(
              style: GoogleFonts.inter(
                fontSize: 42,
                fontWeight: FontWeight.bold,
              ),
              children: const [
                TextSpan(
                  text: 'Kavitha ',
                  style: TextStyle(color: Colors.black87),
                ),
                TextSpan(
                  text: 'Rameshkumar',
                  style: TextStyle(color: Color(0xFF1D4ED8)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Flutter Developer',
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Hey, I'm Kavitha, welcome to my space. I develop and deploy front-end applications, focusing on creating interactive and user-friendly interfaces while seamlessly integrating backend. I optimize UI performance and responsiveness to ensure smooth navigation.",
            style: GoogleFonts.inter(
              fontSize: 15,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _socialIcon(FontAwesomeIcons.linkedinIn),
              _socialIcon(FontAwesomeIcons.instagram),
              _socialIcon(FontAwesomeIcons.envelope),
              _socialIcon(FontAwesomeIcons.medium),
              _socialIcon(FontAwesomeIcons.github),
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download, size: 18),
                label: const Text('Resume'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3B82F6),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.mail_outline, size: 18),
                label: const Text('Contact Me'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade200,
                  foregroundColor: Colors.black87,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
            ),
          ),
        ),
      );
    }

  Widget _socialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 20, color: Colors.black87),
    );
  }

  Widget _buildImageCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, 4),
            blurRadius: 20,
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            'assets/images/profile.png',
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.grey.shade200,
              child: const Center(
                child: Text(
                  'Add picture as assets/images/profile.png',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Centered section title matching the "About Me" style
  Widget _sectionTitle({required IconData icon, required String label, Key? key}) {
    return Row(
      key: key,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: const Color(0xFF3B82F6), size: 36),
        const SizedBox(width: 12),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.black, // Changed from blue to black
          ),
        ),
      ],
    );
  }

}

class NavBar extends StatelessWidget {
  final VoidCallback? onHomeTap;
  final VoidCallback? onAboutTap;
  final VoidCallback? onSkillsTap;
  final VoidCallback? onExperienceTap;
  final VoidCallback? onProjectsTap;
  final String activeSection;

  const NavBar({
    super.key,
    this.onHomeTap,
    this.onAboutTap,
    this.onSkillsTap,
    this.onExperienceTap,
    this.onProjectsTap,
    this.activeSection = 'Home',
  });

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage('assets/images/profile.png'),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Kavitha R',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: const Color(0xFF1E3A8A),
                    ),
                  ),
                  Text(
                    'Flutter Developer',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (!isMobile)
            Row(
              children: [
                _navItem('Home', isActive: activeSection == 'Home', icon: Icons.home_outlined, onTap: onHomeTap),
                _navItem('About', isActive: activeSection == 'About', icon: Icons.person_outline, onTap: onAboutTap),
                _navItem('Skills', isActive: activeSection == 'Skills', icon: Icons.lightbulb_outline, onTap: onSkillsTap),
                _navItem('Experience', isActive: activeSection == 'Experience', icon: Icons.work_outline, onTap: onExperienceTap),
                _navItem('Projects', isActive: activeSection == 'Projects', icon: Icons.rocket_launch_outlined, onTap: onProjectsTap),
              ],
            ),
          if (!isMobile)
            Row(
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download, size: 18),
                  label: const Text('Resume'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black87,
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.chat_bubble_outline, size: 18),
                  label: const Text("Let's Talk"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B82F6),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
          if (isMobile)
            IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        ],
      ),
    );
  }

  Widget _navItem(String title, {bool isActive = false, IconData? icon, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap ?? () {},
      borderRadius: BorderRadius.circular(20),
      hoverColor: Colors.blue.withOpacity(0.05),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
        padding: isActive
            ? const EdgeInsets.symmetric(horizontal: 16, vertical: 8)
            : null,
        decoration: isActive
            ? BoxDecoration(
                color: const Color(0xFFEBF5FF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.blue.shade200),
              )
            : null,
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 16,
                color: isActive ? const Color(0xFF3B82F6) : Colors.grey.shade700,
              ),
              const SizedBox(width: 4),
            ],
            Text(
              title,
              style: GoogleFonts.inter(
                color: isActive
                    ? const Color(0xFF3B82F6)
                    : Colors.grey.shade700,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
