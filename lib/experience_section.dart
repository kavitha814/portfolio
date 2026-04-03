import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 800;

    final List<Map<String, dynamic>> experiences = [
      {
        'date': 'Jun 2025 - Present',
        'title': 'Flutter Developer Freelancer',
        'company': 'The Constellabs',
        'description': [
          'Developed VDriv Partner (driver app) and VDriv People (customer app) for driver allocation and on-demand driving services.',
          'Built modules for service requests, availability updates, campaigns, and car delivery/reservations with a smooth booking flow.',
        ],
      },
      {
        'date': 'Apr 2025 - Jun 2026',
        'title': 'UI/UX Designer Intern',
        'company': 'VIEH GROUP PVT. LTD.',
        'description': [
          'Designed complete UI for a learning platform, including login, signup, user profile, active courses, wishlist, purchase history, and quizzes pages using Figma.',
          'Worked collaboratively in a design team to ensure visually appealing and consistent user experiences across all screens.',
        ],
      },
      {
        'date': 'Jun 2024 - Jul 2024',
        'title': 'Flutter Front-end Developer Intern',
        'company': 'SkyHost Technologies',
        'description': [
          'Developed and deployed over three front-end applications, focusing on creating interactive and user-friendly interfaces while seamlessly integrating backend.',
          'Optimized UI performance and responsiveness by refining code, minimizing load times, and ensuring smooth navigation.',
        ],
      },
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 24,
        vertical: 32,
      ),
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
          // Section header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: const Icon(
                  Icons.work_outline_rounded,
                  color: Color(0xFF4B5563),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'Career Experience',
                  style: GoogleFonts.inter(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black, // Change from black87 to black
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          // Timeline list
          ...List.generate(experiences.length, (index) {
            final exp = experiences[index];
            return _TimelineNode(
              isMobile: isMobile,
              date: exp['date'] as String,
              title: exp['title'] as String,
              company: exp['company'] as String,
              description: List<String>.from(exp['description'] as List),
              isLast: index == experiences.length - 1,
            );
          }),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Timeline node — no IntrinsicHeight, so no overflow during accordion animation
// ─────────────────────────────────────────────────────────────────────────────
class _TimelineNode extends StatelessWidget {
  final bool isMobile;
  final String date;
  final String title;
  final String company;
  final List<String> description;
  final bool isLast;

  const _TimelineNode({
    required this.isMobile,
    required this.date,
    required this.title,
    required this.company,
    required this.description,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Desktop: date label on the left ─────────────────────────────────
        if (!isMobile)
          SizedBox(
            width: 200,
            child: Padding(
              padding: const EdgeInsets.only(top: 16, right: 20),
              child: Text(
                date,
                textAlign: TextAlign.right,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
          ),

        // ── Dot + vertical connector (flows naturally with content height) ──
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16), // top padding so dot aligns with title
            Container(
              width: 14,
              height: 14,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF3B82F6),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3B82F6).withOpacity(0.4),
                    blurRadius: 6,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40, // spacing between cards
                color: Colors.grey.shade300,
              ),
          ],
        ),

        // ── Card content ────────────────────────────────────────────────────
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: 16,
              bottom: isLast ? 0 : 32,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Mobile: show date above the card
                if (isMobile) ...[
                  Text(
                    date,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                _ExpandableCard(
                  title: title,
                  company: company,
                  description: description,
                  isMobile: isMobile,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Expandable card — uses SizeTransition to avoid overflow during collapse
// ─────────────────────────────────────────────────────────────────────────────
class _ExpandableCard extends StatefulWidget {
  final String title;
  final String company;
  final List<String> description;
  final bool isMobile;

  const _ExpandableCard({
    required this.title,
    required this.company,
    required this.description,
    required this.isMobile,
  });

  @override
  State<_ExpandableCard> createState() => _ExpandableCardState();
}

class _ExpandableCardState extends State<_ExpandableCard>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late final AnimationController _ctrl;
  late final Animation<double> _sizeAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _sizeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _expanded = !_expanded;
      _expanded ? _ctrl.forward() : _ctrl.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _expanded ? Colors.blue.shade200 : Colors.grey.shade200,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,   // ← critical: don't expand infinitely
          children: [
            // Header row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: GoogleFonts.inter(
                          fontSize: widget.isMobile ? 16 : 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black, // Change from black87 to black
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.company,
                        style: GoogleFonts.inter(
                          fontSize: widget.isMobile ? 13 : 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF3B82F6),
                        ),
                      ),
                    ],
                  ),
                ),
                RotationTransition(
                  turns: Tween<double>(begin: 0, end: 0.5).animate(_sizeAnim),
                  child: const Icon(Icons.keyboard_arrow_down, color: Colors.blue),
                ),
              ],
            ),
            // Collapsible content — SizeTransition clips cleanly, no overflow
            SizeTransition(
              sizeFactor: _sizeAnim,
              axisAlignment: -1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Divider(color: Colors.grey.shade200, height: 1),
                  ),
                  ...widget.description.map(
                    (desc) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Icon(
                              Icons.check_circle_outline,
                              size: 18,
                              color: Color(0xFF3B82F6),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              desc,
                              style: GoogleFonts.inter(
                                fontSize: widget.isMobile ? 13 : 14,
                                color: Colors.grey.shade700,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
