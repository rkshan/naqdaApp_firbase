import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:naqda/about_us_page.dart';
import 'package:naqda/app_bottom_navigation_bar.dart';
import 'package:naqda/auth_error_message.dart';
import 'package:naqda/get_started_page.dart';
import 'package:naqda/home_page.dart';
import 'package:naqda/news_page.dart';
import 'package:naqda/news_service.dart';

class BuyerHomePage extends StatefulWidget {
  const BuyerHomePage({
    super.key,
    this.user,
    this.newsService = const NewsService(),
  });

  final User? user;
  final NewsService newsService;

  @override
  State<BuyerHomePage> createState() => _BuyerHomePageState();
}

class _BuyerHomePageState extends State<BuyerHomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final page = switch (_selectedIndex) {
      1 => NewsPage(service: widget.newsService),
      2 => const AboutUsPage(),
      _ => _buildDashboard(context),
    };

    return Scaffold(
      body: page,
      bottomNavigationBar: AppBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context) {
    final name = widget.user?.displayName;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7F9),
        foregroundColor: const Color(0xFF0C3D56),
        elevation: 0,
        title: const Text(
          'Buyer Home',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (widget.user != null)
            IconButton(
              tooltip: 'Sign out',
              onPressed: _signOut,
              icon: const Icon(Icons.logout),
            ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              children: [
                Text(
                  name == null || name.isEmpty
                      ? 'Welcome to your marketplace'
                      : 'Welcome, $name',
                  style: const TextStyle(
                    color: Color(0xFF0C3D56),
                    fontSize: 27,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Discover fish species and indicative prices from Sri Lanka’s aquaculture community.',
                  style: TextStyle(
                    color: Color(0xFF5D7381),
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6F5FA),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFC8E7F0)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.shopping_basket_outlined,
                        color: Color(0xFF0B6D93),
                        size: 32,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Find your next catch',
                        style: TextStyle(
                          color: Color(0xFF0C3D56),
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Browse fish details and compare indicative prices by species.',
                        style: TextStyle(
                          color: Color(0xFF405E6B),
                          fontSize: 14,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => HomePage(
                                  user: widget.user,
                                  showBottomNavigationBar: false,
                                  newsService: widget.newsService,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.search),
                          label: const Text('Browse fish'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF66C2E9),
                            foregroundColor: const Color(0xFF0B3550),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Color(0xFF0B6D93),
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Catalog prices are estimates and may vary by seller, location, and availability.',
                        style: TextStyle(
                          color: Color(0xFF5D7381),
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const GetStartedPage()),
        (route) => false,
      );
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(authErrorMessage(error))));
    }
  }
}
