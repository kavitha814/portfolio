import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 800;

    final List<Map<String, dynamic>> projects = [
      {
        'title': 'Python X App',
        'description':
            'An interactive, gamified learning platform designed to help users master Python directly from their phones. This app transforms complex coding concepts into visual lessons and features a built-in compiler that allows users to write and execute standard Python code offline, taking them from zero knowledge to a certified developer.',
        'highlights': [
          'Built-in Offline Python Compiler',
          'Gamified XP & Reward System',
          'Interactive Visual Lessons',
          'Course Completion Certificates',
        ],
        'techStack': ['Flutter', 'Dart', 'Pyodide', 'Riverpod', 'Lottie Animations'],
        'image': 'assets/images/project1.png',
        'url': 'https://pythonx-1685.web.app/',
        'isReverse': false,
      },
      {
        'title': 'V-Driv Partner App',
        'description':
            'A professional driver-side management platform featuring real-time tracking, optimized route planning, and integrated delivery management. This app streamlines on-demand service logistics with a focus on ease of use and performance.',
        'highlights': [
          'Real-time Driver Location Tracking',
          'Route Optimization Algorithms',
          'Automated Booking Allocation',
          'Earnings Dashboard & Reports',
        ],
        'techStack': ['Flutter', 'Firebase', 'Google Maps API', 'Node.js'],
        'image': 'assets/images/project2.png',
        'url': '', 
        'isReverse': true,
      },
    ];

    return Column(
      children: projects.map((project) {
        return _ProjectCard(
          project: project,
          isMobile: isMobile,
        );
      }).toList(),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  final bool isMobile;

  const _ProjectCard({
    required this.project,
    required this.isMobile,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> with TickerProviderStateMixin {
  final ValueNotifier<bool> _isHovered = ValueNotifier<bool>(false);
  late AnimationController _entryController;
  late Animation<Offset> _imageSlideAnim;
  late Animation<Offset> _textSlideAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    final bool isReverse = widget.project['isReverse'] as bool;

    _imageSlideAnim = Tween<Offset>(
      begin: Offset(isReverse ? 0.3 : -0.3, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
    ));

    _textSlideAnim = Tween<Offset>(
      begin: Offset(isReverse ? -0.3 : 0.3, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
    ));

    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
    ));

    _entryController.forward();
  }

  @override
  void dispose() {
    _entryController.dispose();
    _isHovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isReverse = widget.project['isReverse'] as bool;
    
    Widget imageContent = MouseRegion(
      onEnter: (_) => _isHovered.value = true,
      onExit: (_) => _isHovered.value = false,
      child: ValueListenableBuilder<bool>(
        valueListenable: _isHovered,
        builder: (context, hovered, child) {
          return AnimatedScale(
            scale: hovered ? 1.02 : 1.0,
            duration: const Duration(milliseconds: 300),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: widget.isMobile ? 0 : 20),
              child: Container(
                height: widget.isMobile ? 220 : 380,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: hovered 
                          ? const Color(0xFF1D4ED8).withOpacity(0.2)
                          : Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: RepaintBoundary(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            widget.project['image'],
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Center(
                              child: Icon(Icons.image, size: 50, color: Colors.grey.shade400),
                            ),
                          ),
                        ),
                      ),
                      AnimatedOpacity(
                        opacity: hovered ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 300),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: const BoxDecoration(
                                color: Color(0xFF3B82F6), // Changed from purple to blue
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.open_in_new_rounded,
                                size: 24,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );

    Widget textContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.project['title'],
          style: GoogleFonts.inter(
            fontSize: widget.isMobile ? 24 : 32,
            fontWeight: FontWeight.bold,
            color: Colors.black, // Changed from blue to black
          ),
        ),
        const SizedBox(height: 16),
        Text(
          widget.project['description'],
          style: GoogleFonts.inter(
            fontSize: 16,
            color: Colors.grey.shade700,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'KEY HIGHLIGHTS',
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.black, // Changed from withOpacity(0.6) to full black
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        // Two-column layout for highlights
        Wrap(
          spacing: 30,
          runSpacing: 16,
          children: (widget.project['highlights'] as List).map((h) => SizedBox(
            width: widget.isMobile ? double.infinity : 220,
            child: Row(
              children: [
                const Icon(
                  Icons.play_arrow_outlined,
                  size: 16,
                  color: Color(0xFF3B82F6), // Changed from purple to blue
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    h,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          )).toList(),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: (widget.project['techStack'] as List).map((tech) => _TechPill(label: tech)).toList(),
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 120),
      child: GestureDetector(
        onTap: () async {
          final String url = widget.project['url'] as String;
          if (url.isNotEmpty) {
            final Uri uri = Uri.parse(url);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri);
            }
          }
        },
        child: MouseRegion(
          cursor: (widget.project['url'] as String).isNotEmpty 
              ? SystemMouseCursors.click 
              : SystemMouseCursors.basic,
          child: FadeTransition(
            opacity: _fadeAnim,
            child: widget.isMobile
                ? Column(
                    children: [
                      SlideTransition(position: _imageSlideAnim, child: imageContent),
                      const SizedBox(height: 30),
                      SlideTransition(position: _textSlideAnim, child: textContent),
                    ],
                  )
                : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (!isReverse) ...[
                          Expanded(flex: 5, child: SlideTransition(position: _imageSlideAnim, child: imageContent)),
                          const SizedBox(width: 60),
                          Expanded(flex: 4, child: SlideTransition(position: _textSlideAnim, child: textContent)),
                        ] else ...[
                          Expanded(flex: 4, child: SlideTransition(position: _textSlideAnim, child: textContent)),
                          const SizedBox(width: 60),
                          Expanded(flex: 5, child: SlideTransition(position: _imageSlideAnim, child: imageContent)),
                        ],
                      ],
                    ),
          ),
        ),
      ),
    );
  }
}

class _TechPill extends StatefulWidget {
  final String label;

  const _TechPill({required this.label});

  @override
  State<_TechPill> createState() => _TechPillState();
}

class _TechPillState extends State<_TechPill> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: _isHovered ? const Color(0xFFEBF5FF) : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: _isHovered ? const Color(0xFF3B82F6) : Colors.grey.shade300,
            width: 1.5,
          ),
          boxShadow: _isHovered ? [
            BoxShadow(
              color: const Color(0xFF3B82F6).withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ] : [],
        ),
        child: Text(
          widget.label,
          style: GoogleFonts.inter(
            fontSize: 12,
            color: _isHovered ? const Color(0xFF1D4ED8) : Colors.grey.shade700,
            fontWeight: _isHovered ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
