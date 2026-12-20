import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  static const _services = [
    (icon: Icons.agriculture_outlined, title: 'Smart Farm Management'),
    (icon: Icons.school_outlined, title: 'Hands-on Training'),
    (icon: Icons.support_agent_outlined, title: '24/7 Expert Support'),
    (icon: Icons.campaign_outlined, title: 'Awareness & Outreach'),
    (icon: Icons.health_and_safety_outlined, title: 'Disease Prevention Kits'),
    (icon: Icons.public_outlined, title: 'Export Market Guidance'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7F9),
        foregroundColor: const Color(0xFF0C3D56),
        elevation: 0,
        title: const Text(
          'About Us',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6F5FA),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.water_outlined,
                        color: Color(0xFF0B6D93),
                        size: 38,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'National Aquaculture Development Authority (NAQDA)',
                        style: TextStyle(
                          color: Color(0xFF0C3D56),
                          fontSize: 24,
                          height: 1.2,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Established in 1999 under the National Aquaculture Development Authority Act No. 53 of 1998, NAQDA is Sri Lanka’s premier government body driving the sustainable growth of aquaculture and inland fisheries.',
                  style: TextStyle(
                    color: Color(0xFF405E6B),
                    fontSize: 16,
                    height: 1.65,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Under the Ministry of Fisheries, our Ornamental Aquaculture Development Unit empowers local communities through innovation, training, and global market access—making Sri Lanka a leader in ornamental fish production.',
                  style: TextStyle(
                    color: Color(0xFF405E6B),
                    fontSize: 16,
                    height: 1.65,
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'How we support you',
                  style: TextStyle(
                    color: Color(0xFF0C3D56),
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                for (final service in _services) ...[
                  _ServiceCard(icon: service.icon, title: service.title),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFDCE8ED)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF0B6D93)),
          const SizedBox(width: 13),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Color(0xFF0C3D56),
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
