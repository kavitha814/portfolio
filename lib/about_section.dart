import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, color: Color(0xFF1D4ED8), size: 36),
            const SizedBox(width: 12),
            Text(
              'About Me',
              style: GoogleFonts.inter(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 60),

        isMobile
            ? Column(
                children: [
                  _buildProfileImage(),
                  const SizedBox(height: 40),
                  _buildAboutText(),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 4, child: Center(child: _buildProfileImage())),
                  const SizedBox(width: 40),
                  Expanded(flex: 6, child: _buildAboutText()),
                ],
              ),
        const SizedBox(height: 80),

        Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: [
            _buildStatBox(FontAwesomeIcons.laptopCode, '8+', 'HACKATHONS'),
            _buildStatBox(FontAwesomeIcons.code, '1500+', 'PROBLEMS SOLVED'),
            _buildStatBox(FontAwesomeIcons.rocket, '8+', 'LIVE PROJECTS'),
            _buildStatBox(FontAwesomeIcons.bolt, '8.45', 'CURRENT CGPA'),
          ],
        ),
        const SizedBox(height: 80),

        isMobile
            ? Column(
                children: [
                  _buildMissionVisionCard(
                    icon: Icons.lightbulb_outline,
                    title: 'My Mission',
                    description:
                        'Focused on learning new technologies by actually using them, not just reading about them. Coding is treated as a daily practice, whether it is building features, fixing problems, or experimenting with ideas. Projects are used as a way to understand systems deeply and turn concepts into something real and usable.',
                    borderColor: const Color(0xFF8B5CF6),
                  ),
                  const SizedBox(height: 20),
                  _buildMissionVisionCard(
                    icon: FontAwesomeIcons.brain,
                    title: 'My Vision',
                    description:
                        'Driven by steady growth and long-term clarity. The path is shaped around strong fundamentals, clean problem-solving, and consistent effort, with the aim of working in a product-based environment where quality, scale, and user experience matter. Learning, building, and improving remain constant, while projects act as proof of progress and skill.',
                    borderColor: const Color(0xFFF59E0B),
                  ),
                ],
              )
            : IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _buildMissionVisionCard(
                        icon: Icons.lightbulb_outline,
                        title: 'My Mission',
                        description:
                            'Focused on learning new technologies by actually using them, not just reading about them. Coding is treated as a daily practice, whether it is building features, fixing problems, or experimenting with ideas. Projects are used as a way to understand systems deeply and turn concepts into something real and usable.',
                        borderColor: const Color(0xFF8B5CF6),
                      ),
                    ),
                    const SizedBox(width: 30),
                    Expanded(
                      child: _buildMissionVisionCard(
                        icon: FontAwesomeIcons.brain,
                        title: 'My Vision',
                        description:
                            'Driven by steady growth and long-term clarity. The path is shaped around strong fundamentals, clean problem-solving, and consistent effort, with the aim of working in a product-based environment where quality, scale, and user experience matter. Learning, building, and improving remain constant, while projects act as proof of progress and skill.',
                        borderColor: const Color(0xFFF59E0B),
                      ),
                    ),
                  ],
                ),
              ),
      ],
    );
  }

  Widget _buildProfileImage() {
    return Container(
      width: 250,
      height: 250,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: Colors.white, width: 8),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/profile.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: Colors.grey.shade200,
            child: const Icon(Icons.person, size: 80, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildAboutText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: GoogleFonts.inter(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            children: const [
              TextSpan(text: "Hello, I'm "),
              TextSpan(
                text: "Kavitha R",
                style: TextStyle(color: Color(0xFF1D4ED8)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "I'm a B.Tech student in Computer Science and Business Systems who enjoys learning new technologies and coding regularly. I like understanding how systems work and building solutions that are practical and easy to use. Through hands-on projects and consistent practice, I focus on learning consistently and preparing myself for real-world product development.",
          style: GoogleFonts.inter(
            fontSize: 16,
            color: Colors.grey.shade700,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
                color: const Color(0xFF10B981).withOpacity(0.3), width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF10B981),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Open to Collaboration',
                style: GoogleFonts.inter(
                  color: const Color(0xFF10B981),
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatBox(IconData icon, String value, String label) {
    return Container(
      width: 220,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.grey.shade400, size: 28),
              const SizedBox(width: 12),
              Text(
                value,
                style: GoogleFonts.inter(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1D4ED8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMissionVisionCard({
    required IconData icon,
    required String title,
    required String description,
    required Color borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            offset: const Offset(0, 4),
            blurRadius: 20,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: borderColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: borderColor, size: 28),
                    const SizedBox(width: 12),
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: borderColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  description,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    color: Colors.grey.shade700,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
