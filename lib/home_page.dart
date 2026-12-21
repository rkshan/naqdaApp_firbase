import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:naqda/about_us_page.dart';
import 'package:naqda/app_bottom_navigation_bar.dart';
import 'package:naqda/fish_details_page.dart';
import 'package:naqda/news_page.dart';
import 'package:naqda/news_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.user,
    this.showBottomNavigationBar = true,
    this.newsService = const NewsService(),
  });

  final User? user;
  final bool showBottomNavigationBar;
  final NewsService newsService;

  static const _fishSpecies = [
    _FishSpecies(
      category: 'Tilapia',
      name: 'Nile Tilapia',
      scientificName: 'Oreochromis niloticus',
      commercialRole: 'Primary freshwater catch across lakes and reservoirs',
      priceLkrPerKg: 850,
      imageAsset: 'assets/images/fish/nile_tilapia.jpg',
    ),
    _FishSpecies(
      category: 'Tilapia',
      name: 'Mozambique Tilapia',
      scientificName: 'Oreochromis mossambicus',
      commercialRole: 'Reservoir fishery',
      priceLkrPerKg: 750,
      imageAsset: 'assets/images/fish/mozambique_tilapia.jpg',
    ),
    _FishSpecies(
      category: 'Exotic & Major Carps',
      name: 'Common Carp',
      scientificName: 'Cyprinus carpio',
      commercialRole: 'Commercial breeding & inland stocking',
      priceLkrPerKg: 1200,
      imageAsset: 'assets/images/fish/common_carp.jpg',
    ),
    _FishSpecies(
      category: 'Exotic & Major Carps',
      name: 'Grass Carp',
      scientificName: 'Ctenopharyngodon idella',
      commercialRole: 'Herbivorous control & commercial farm fish',
      priceLkrPerKg: 950,
      imageAsset: 'assets/images/fish/grass_carp.jpg',
    ),
    _FishSpecies(
      category: 'Exotic & Major Carps',
      name: 'Bighead Carp',
      scientificName: 'Hypophthalmichthys nobilis',
      commercialRole: 'Reservoir fishery',
      priceLkrPerKg: 1000,
      imageAsset: 'assets/images/fish/bighead_carp.jpg',
    ),
    _FishSpecies(
      category: 'Exotic & Major Carps',
      name: 'Catla',
      scientificName: 'Labeo catla',
      commercialRole: 'Major Indian carp stocked in inland waters',
      priceLkrPerKg: 1200,
      imageAsset: 'assets/images/fish/catla.jpg',
    ),
    _FishSpecies(
      category: 'Exotic & Major Carps',
      name: 'Rohu',
      scientificName: 'Labeo rohita',
      commercialRole: 'Commercial freshwater food fish',
      priceLkrPerKg: 1100,
      imageAsset: 'assets/images/fish/rohu.jpg',
    ),
    _FishSpecies(
      category: 'Exotic & Major Carps',
      name: 'Mrigal',
      scientificName: 'Cirrhinus mrigala',
      commercialRole: 'Bottom-dwelling commercial carp',
      priceLkrPerKg: 900,
      imageAsset: 'assets/images/fish/mrigal.jpg',
    ),
    _FishSpecies(
      category: 'Indigenous Food Fish',
      name: 'Green Chromide (Etroplus)',
      scientificName: 'Etroplus suratensis',
      commercialRole: 'Brackish/freshwater food fish (Karimeen / Pearlspot)',
      priceLkrPerKg: 1800,
      imageAsset: 'assets/images/fish/green_chromide.jpg',
    ),
    _FishSpecies(
      category: 'Indigenous Food Fish',
      name: 'Striped Snakehead',
      scientificName: 'Channa striata',
      commercialRole: 'Local inland fishing (Lula)',
      priceLkrPerKg: 1500,
      imageAsset: 'assets/images/fish/striped_snakehead.jpg',
    ),
    _FishSpecies(
      category: 'Indigenous Food Fish',
      name: 'Butter Catfish',
      scientificName: 'Ompok bimaculatus',
      commercialRole: 'Riverine fishery (Walaya)',
      priceLkrPerKg: 1300,
      imageAsset: 'assets/images/fish/butter_catfish.jpg',
    ),
  ];

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (!widget.showBottomNavigationBar) {
      return _buildHomeScaffold(context);
    }

    final page = switch (_selectedIndex) {
      1 => NewsPage(service: widget.newsService),
      2 => const AboutUsPage(),
      _ => _buildHomeScaffold(context),
    };

    return Scaffold(
      body: page,
      bottomNavigationBar: AppBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildHomeScaffold(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/naqda.jpg',
                            key: const ValueKey('home-brand-logo'),
                            width: 46,
                            height: 46,
                            fit: BoxFit.contain,
                            semanticLabel: 'NAQDA Sri Lanka logo',
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'NAQDA',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                              color: Color(0xFF0C3D56),
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE6F5FA),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              widget.user == null ? 'GUEST' : 'SIGNED IN',
                              style: const TextStyle(
                                color: Color(0xFF0B6D93),
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          if (widget.user != null)
                            IconButton(
                              tooltip: 'Sign out',
                              onPressed: () async {
                                try {
                                  await FirebaseAuth.instance.signOut();
                                } on FirebaseAuthException catch (error) {
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Unable to sign out: ${error.message ?? error.code}',
                                      ),
                                    ),
                                  );
                                }
                              },
                              icon: const Icon(
                                Icons.logout,
                                color: Color(0xFF0B6D93),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 36),
                      const Text(
                        'Welcome to NAQDA',
                        style: TextStyle(
                          fontSize: 30,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0C3D56),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Explore Sri Lanka’s aquaculture community and discover what NAQDA has to offer.',
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.5,
                          color: Color(0xFF5D7381),
                        ),
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'Fish Encyclopedia',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0C3D56),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Explore freshwater and brackish-water fish. Tap a price to view details and buy.',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.4,
                          color: Color(0xFF5D7381),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Fish Species',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF0C3D56),
                              ),
                            ),
                          ),
                          Text(
                            '${HomePage._fishSpecies.length} species',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF5D7381),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      for (final fish in HomePage._fishSpecies) ...[
                        _FishSpeciesCard(
                          fish: fish,
                          onPriceTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => FishDetailsPage(
                                  name: fish.name,
                                  category: fish.category,
                                  scientificName: fish.scientificName,
                                  commercialRole: fish.commercialRole,
                                  priceLkrPerKg: fish.priceLkrPerKg,
                                  imageAsset: fish.imageAsset,
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                      ],
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FishSpeciesCard extends StatelessWidget {
  const _FishSpeciesCard({required this.fish, required this.onPriceTap});

  final _FishSpecies fish;
  final VoidCallback onPriceTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDCE8ED)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (fish.imageAsset case final imageAsset?)
              Image.asset(
                imageAsset,
                key: ValueKey('fish-photo-${fish.name}'),
                height: 170,
                fit: BoxFit.cover,
                semanticLabel: '${fish.name} photo',
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 170,
                  color: const Color(0xFFE6F5FA),
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: Color(0xFF0B6D93),
                    size: 40,
                  ),
                ),
              )
            else
              Container(
                height: 110,
                color: const Color(0xFFE6F5FA),
                child: const Icon(
                  Icons.set_meal_outlined,
                  color: Color(0xFF0B6D93),
                  size: 40,
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fish.category,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                      color: Color(0xFF0B6D93),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    fish.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0C3D56),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    fish.scientificName,
                    style: const TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: Color(0xFF5D7381),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    fish.commercialRole,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.35,
                      color: Color(0xFF405E6B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: onPriceTap,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6F5FA),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.sell_outlined,
                            color: Color(0xFF0B6D93),
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Rs. ${fish.priceLkrPerKg} / kg',
                            style: const TextStyle(
                              color: Color(0xFF0B6D93),
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_forward_ios,
                            color: Color(0xFF0B6D93),
                            size: 12,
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

class _FishSpecies {
  const _FishSpecies({
    required this.category,
    required this.name,
    required this.scientificName,
    required this.commercialRole,
    required this.priceLkrPerKg,
    this.imageAsset,
  });

  final String category;
  final String name;
  final String scientificName;
  final String commercialRole;
  final int priceLkrPerKg;
  final String? imageAsset;
}
