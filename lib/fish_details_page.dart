import 'package:flutter/material.dart';
import 'package:naqda/login.dart';

class FishDetailsPage extends StatelessWidget {
  const FishDetailsPage({
    super.key,
    required this.name,
    required this.category,
    required this.scientificName,
    required this.commercialRole,
    required this.priceLkrPerKg,
    this.imageAsset,
  });

  final String name;
  final String category;
  final String scientificName;
  final String commercialRole;
  final int priceLkrPerKg;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7F9),
        foregroundColor: const Color(0xFF0C3D56),
        title: const Text('Fish details'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
              children: [
                if (imageAsset case final asset?)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      asset,
                      height: 220,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 220,
                        color: const Color(0xFFE6F5FA),
                        child: const Icon(
                          Icons.image_not_supported_outlined,
                          color: Color(0xFF0B6D93),
                          size: 48,
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 22),
                Text(
                  category.toUpperCase(),
                  style: const TextStyle(
                    color: Color(0xFF0B6D93),
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  name,
                  style: const TextStyle(
                    color: Color(0xFF0C3D56),
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  scientificName,
                  style: const TextStyle(
                    color: Color(0xFF5D7381),
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  commercialRole,
                  style: const TextStyle(
                    color: Color(0xFF405E6B),
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFDCE8ED)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Indicative price',
                        style: TextStyle(
                          color: Color(0xFF5D7381),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Rs. $priceLkrPerKg / kg',
                        style: const TextStyle(
                          color: Color(0xFF0C3D56),
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Sample estimate only. Actual prices may vary by seller, location, and availability.',
                        style: TextStyle(
                          color: Color(0xFF5D7381),
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  height: 54,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              const LoginPage(selectedRole: 'Buyers'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_bag_outlined),
                    label: const Text('Buy as a buyer'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF66C2E9),
                      foregroundColor: const Color(0xFF0B3550),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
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
  }
}
