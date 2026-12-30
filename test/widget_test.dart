import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:naqda/about_us_page.dart';
import 'package:naqda/buyer_home_page.dart';
import 'package:naqda/login.dart';
import 'package:naqda/home_page.dart';
import 'package:naqda/get_started_page.dart';
import 'package:naqda/naqd_homepage.dart';
import 'package:naqda/news_page.dart';
import 'package:naqda/news_service.dart';
import 'package:naqda/role_selection.dart';
import 'package:naqda/signup.dart';

void main() {
  testWidgets('about page shows NAQDA overview and support services', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AboutUsPage()));

    expect(find.text('About Us'), findsOneWidget);
    expect(
      find.textContaining(
        'National Aquaculture Development Authority Act No. 53 of 1998',
      ),
      findsOneWidget,
    );
    for (final service in [
      'Smart Farm Management',
      'Hands-on Training',
      '24/7 Expert Support',
      'Awareness & Outreach',
      'Disease Prevention Kits',
      'Export Market Guidance',
    ]) {
      await tester.scrollUntilVisible(
        find.text(service),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text(service), findsOneWidget);
    }
  });

  testWidgets('news page fetches articles and opens fetched details', (
    WidgetTester tester,
  ) async {
    final client = MockClient((request) async {
      if (request.url.path.endsWith('/news.php')) {
        return http.Response('''
          <div id="items-container">
            <div class="news-item">
              <div class="news-item-image">
                <img src="uploaddocument/events/example.jpg">
              </div>
              <div class="news-item-content">
                <div class="news-meta"><span>December 15, 2026</span></div>
                <h3 class="news-title">Live news headline</h3>
                <p class="news-excerpt">News summary</p>
                <button class="btn-detail" data-id="7">Read</button>
              </div>
            </div>
          </div>
          ''', 200);
      }
      return http.Response(
        '<h2>Live news headline</h2><p>Published: 2026-12-15</p>'
        '<div>Full article text.</div>',
        200,
      );
    });

    await tester.pumpWidget(
      MaterialApp(
        home: NewsPage(service: NewsService(client: client)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Live news headline'), findsOneWidget);
    expect(find.text('News summary'), findsOneWidget);

    await tester.tap(find.text('Live news headline'));
    await tester.pumpAndSettle();

    expect(find.text('Full article text.'), findsOneWidget);
  });

  testWidgets('welcome page includes NAQDA news and onboarding action', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: GetStartedPage()));

    expect(find.text('Aquaculture for a thriving Sri Lanka.'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('NAQDA News'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('NAQDA News'), findsOneWidget);

    const newsStories = [
      (
        'NAQDA Successfully Completes Community Development Training Programme to Strengthen Public Sector Leadership',
        'Community development',
      ),
      (
        "Regional 'AquaLivelihood' Project to Empower 11,000 Small-Scale Fish Farming Families in Sri Lanka Launched",
        'Development project',
      ),
      (
        'Signed an MoU with NARA to carry out joint research activities',
        'Research partnership',
      ),
    ];
    for (final (title, category) in newsStories) {
      await tester.scrollUntilVisible(
        find.text(title),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
      expect(find.byKey(ValueKey('news-photo-$category')), findsOneWidget);
    }
  });

  testWidgets('home page shows fish encyclopedia species', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: HomePage(newsService: _emptyNewsService())),
    );

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(3));
    expect(find.byKey(const ValueKey('home-brand-logo')), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Fish Encyclopedia'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Fish Encyclopedia'), findsOneWidget);
    expect(find.text('Fish Species'), findsOneWidget);
    expect(find.text('11 species'), findsOneWidget);

    const species = [
      ('Nile Tilapia', 'Oreochromis niloticus'),
      ('Mozambique Tilapia', 'Oreochromis mossambicus'),
      ('Common Carp', 'Cyprinus carpio'),
      ('Grass Carp', 'Ctenopharyngodon idella'),
      ('Bighead Carp', 'Hypophthalmichthys nobilis'),
      ('Catla', 'Labeo catla'),
      ('Rohu', 'Labeo rohita'),
      ('Mrigal', 'Cirrhinus mrigala'),
      ('Green Chromide (Etroplus)', 'Etroplus suratensis'),
      ('Striped Snakehead', 'Channa striata'),
      ('Butter Catfish', 'Ompok bimaculatus'),
    ];
    const picturedFish = {
      'Nile Tilapia',
      'Mozambique Tilapia',
      'Common Carp',
      'Grass Carp',
      'Bighead Carp',
      'Catla',
      'Rohu',
      'Mrigal',
      'Green Chromide (Etroplus)',
      'Striped Snakehead',
      'Butter Catfish',
    };

    for (final (fishName, scientificName) in species) {
      await tester.scrollUntilVisible(
        find.text(fishName),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text(fishName), findsOneWidget);
      expect(find.text(scientificName), findsOneWidget);
      if (picturedFish.contains(fishName)) {
        expect(find.byKey(ValueKey('fish-photo-$fishName')), findsOneWidget);
      }
    }
  });

  testWidgets('buyer home offers a route to browse fish', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: BuyerHomePage()));

    expect(find.text('Buyer Home'), findsOneWidget);
    expect(find.text('Welcome to your marketplace'), findsOneWidget);
    expect(find.text('Browse fish'), findsOneWidget);

    await tester.tap(find.text('Browse fish'));
    await tester.pumpAndSettle();

    expect(find.text('Fish Encyclopedia'), findsOneWidget);
  });

  testWidgets('fish price opens details and requires a buyer login to buy', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          showBottomNavigationBar: false,
          newsService: _emptyNewsService(),
        ),
      ),
    );

    await tester.scrollUntilVisible(
      find.text('Rs. 850 / kg'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rs. 850 / kg'));
    await tester.pumpAndSettle();

    expect(find.text('Fish details'), findsOneWidget);
    expect(find.text('Indicative price'), findsOneWidget);
    expect(find.text('Rs. 850 / kg'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Buy as a buyer'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buy as a buyer'));
    await tester.pumpAndSettle();

    expect(find.text('Log in - Buyers'), findsOneWidget);
    expect(find.text('Welcome back, Buyers'), findsOneWidget);
  });

  testWidgets('login page shows branding and form fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Log in'), findsWidgets);
  });

  testWidgets('login validates required fields before authentication', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    await tester.tap(find.byType(ElevatedButton).first);
    await tester.pumpAndSettle();

    expect(find.text('Enter your email address.'), findsOneWidget);
    expect(find.text('Enter your password.'), findsOneWidget);
  });

  testWidgets('NAQDA login does not offer a signup shortcut', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: LoginPage(selectedRole: 'NAQDA')),
    );

    expect(find.text('Welcome back, NAQDA'), findsOneWidget);
    expect(find.text('Sign up'), findsNothing);
  });

  testWidgets('farmer and buyer login screens keep their selected roles', (
    WidgetTester tester,
  ) async {
    for (final role in ['Farmers', 'Buyers']) {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      await tester.pumpWidget(MaterialApp(home: LoginPage(selectedRole: role)));

      expect(find.text('Log in - $role'), findsOneWidget);
      expect(find.text('Welcome back, $role'), findsOneWidget);
      await tester.ensureVisible(find.text('Sign up'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sign up'));
      await tester.pumpAndSettle();
      expect(find.text('Role: $role'), findsOneWidget);
    }
  });

  testWidgets('signup validates account fields before authentication', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: SignUpPage(selectedRole: 'Farmers')),
    );

    expect(find.text('Role: Farmers'), findsOneWidget);
    await tester.ensureVisible(find.byType(ElevatedButton).first);
    await tester.tap(find.byType(ElevatedButton).first);
    await tester.pumpAndSettle();

    expect(find.text('Enter your full name.'), findsOneWidget);
    expect(find.text('Enter your email address.'), findsOneWidget);
    expect(find.text('Create a password.'), findsOneWidget);
  });

  testWidgets('NAQDA management page shows farmer and buyer options', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: NaqdHomePage(newsService: _emptyNewsService())),
    );

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(4));
    expect(find.text('NAQDA Management'), findsOneWidget);
    expect(find.text('Manage Farmers'), findsOneWidget);
    expect(find.text('Manage Buyers'), findsOneWidget);
  });

  testWidgets('bottom navigation switches home categories', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: HomePage(newsService: _emptyNewsService())),
    );

    await tester.tap(find.byType(NavigationDestination).at(1));
    await tester.pumpAndSettle();
    expect(find.text('NAQDA News'), findsOneWidget);
    expect(
      find.text('There are no news articles available right now.'),
      findsOneWidget,
    );

    await tester.tap(find.byType(NavigationDestination).at(2));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('How we support you'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('How we support you'), findsOneWidget);
  });

  testWidgets(
    'role selection shows all roles and enables continue after selection',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: RoleSelectionPage()));

      expect(find.text('NAQDA'), findsOneWidget);
      expect(find.text('Farmers'), findsOneWidget);
      expect(find.text('Buyers'), findsOneWidget);
      expect(find.text('Guest User'), findsOneWidget);
      expect(
        tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed,
        isNull,
      );

      await tester.tap(find.text('Farmers'));
      await tester.pumpAndSettle();

      expect(
        tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed,
        isNotNull,
      );

      await tester.ensureVisible(find.text('Continue'));
      await tester.pumpAndSettle();
    },
  );

  testWidgets('guest selection opens the home page without sign-up', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Column(
              children: [
                const Text('Public welcome'),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const RoleSelectionPage(),
                      ),
                    );
                  },
                  child: const Text('Open roles'),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open roles'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guest User'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to NAQDA'), findsOneWidget);
    expect(find.text('GUEST'), findsOneWidget);
    expect(find.text('Explore'), findsNothing);
    expect(find.text('Aquaculture'), findsNothing);
    expect(find.text('Marketplace'), findsNothing);
    expect(find.text('Public welcome'), findsNothing);
    expect(find.text('Create Account'), findsNothing);
  });
}

NewsService _emptyNewsService() {
  return NewsService(
    client: MockClient(
      (request) async => http.Response('<div id="items-container"></div>', 200),
    ),
  );
}
