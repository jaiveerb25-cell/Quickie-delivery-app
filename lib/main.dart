
import 'package:flutter/material.dart';

void main() {
  runApp(const QuickieApp());
}

const navy = Color(0xFF171D2B);
const orange = Color(0xFFFF7043);
const cream = Color(0xFFFFF9F5);
const grey = Color(0xFF777E8B);
const pale = Color(0xFFFFE8DF);

final servicesKey = GlobalKey();
final stepsKey = GlobalKey();

class QuickieApp extends StatelessWidget {
  const QuickieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quickie - Everything, Delivered.',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: orange,
          primary: orange,
        ),
        fontFamily: 'Roboto',
      ),
      home: const LandingPage(),
    );
  }
}

// ---------------- LANDING PAGE ----------------

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth > 760;

          return SingleChildScrollView(
            child: Column(
              children: [
                _navbar(context, wide),
                _hero(context, wide),
                _categories(wide),
                _howItWorks(wide),
                _features(wide),
                _cta(context),
                _footer(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _navbar(BuildContext context, bool wide) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: wide ? 70 : 22,
        vertical: 20,
      ),
      child: Row(
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: orange,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.bolt_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'quickie.',
                style: TextStyle(
                  color: navy,
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.4,
                ),
              ),
            ],
          ),
          const Spacer(),
          if (wide) ...[
            _navLink('Home', () {}),
            _navLink('Services', () => _scroll(context, 'services')),
            _navLink('How it works', () => _scroll(context, 'steps')),
            const SizedBox(width: 20),
          ],
          OutlinedButton(
            onPressed: () => _auth(context, false),
            style: OutlinedButton.styleFrom(
              foregroundColor: navy,
              side: const BorderSide(color: Color(0xFFE6DFD9)),
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 15,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Log in',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 10),
          if (wide)
            ElevatedButton(
              onPressed: () => _auth(context, true),
              style: _buttonStyle(),
              child: const Text('Get started'),
            ),
        ],
      ),
    );
  }

  Widget _navLink(String text, VoidCallback action) {
    return TextButton(
      onPressed: action,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Text(
          text,
          style: const TextStyle(
            color: grey,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _hero(BuildContext context, bool wide) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: wide ? 70 : 24,
        vertical: wide ? 65 : 35,
      ),
      child: wide
          ? Row(
              children: [
                Expanded(child: _heroText(context)),
                const SizedBox(width: 30),
                Expanded(child: _phonePreview()),
              ],
            )
          : Column(
              children: [
                _heroText(context),
                const SizedBox(height: 40),
                _phonePreview(),
              ],
            ),
    );
  }

  Widget _heroText(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: pale,
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bolt, color: orange, size: 16),
              SizedBox(width: 6),
              Text(
                'FAST. FRESH. AT YOUR DOOR.',
                style: TextStyle(
                  color: orange,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Everything you need.\nDelivered in a',
          style: TextStyle(
            fontSize: 38,
            height: 1.18,
            fontWeight: FontWeight.w900,
            color: navy,
            letterSpacing: -1.8,
          ),
        ),
        const Text(
          'Quickie.',
          style: TextStyle(
            fontSize: 49,
            height: 1.2,
            fontWeight: FontWeight.w900,
            color: orange,
            letterSpacing: -2,
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'From your favourite meals to daily essentials, '
          'get everything you need without the wait.',
          style: TextStyle(
            color: grey,
            fontSize: 15,
            height: 1.8,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: () => _auth(context, true),
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: const Text('Start ordering'),
              style: _buttonStyle(),
            ),
            OutlinedButton.icon(
              onPressed: () => _scroll(context, 'services'),
              icon: const Icon(Icons.explore_outlined, size: 18),
              label: const Text('Explore services'),
              style: OutlinedButton.styleFrom(
                foregroundColor: navy,
                side: const BorderSide(color: Color(0xFFE6DFD9)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 17,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 35),
        const Wrap(
          spacing: 25,
          runSpacing: 15,
          children: [
            _TrustItem(icon: Icons.bolt, text: 'Fast delivery'),
            _TrustItem(icon: Icons.verified_user, text: 'Reliable service'),
          ],
        ),
      ],
    );
  }

  Widget _phonePreview() {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 390),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFFFFEDE5),
          borderRadius: BorderRadius.circular(32),
        ),
        child: Stack(
          children: [
            Positioned(
              right: 0,
              top: 0,
              child: Icon(
                Icons.circle,
                size: 100,
                color: orange.withOpacity(0.10),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    const Icon(Icons.location_on,
                        color: orange, size: 18),
                    const SizedBox(width: 5),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('DELIVERING TO',
                              style: TextStyle(
                                  fontSize: 9,
                                  color: grey,
                                  fontWeight: FontWeight.bold)),
                          Text('Your Location',
                              style: TextStyle(
                                  color: navy,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13)),
                        ],
                      ),
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person_outline, color: navy),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: navy,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('SPECIAL OFFER',
                                style: TextStyle(
                                    color: orange,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold)),
                            SizedBox(height: 8),
                            Text('Cravings?\nWe got you.',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 21,
                                    height: 1.2,
                                    fontWeight: FontWeight.w900)),
                            SizedBox(height: 8),
                            Text('Your next favourite meal awaits.',
                                style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 10)),
                          ],
                        ),
                      ),
                      const Icon(Icons.fastfood_rounded,
                          color: orange, size: 65),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Explore categories',
                        style: TextStyle(
                            fontWeight: FontWeight.w900,
                            color: navy,
                            fontSize: 15)),
                    Text('View all',
                        style: TextStyle(color: orange, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  children: const [
                    _MiniCategory(Icons.fastfood, 'Food', Color(0xFFFFD8C8)),
                    _MiniCategory(Icons.shopping_basket, 'Grocery', Color(0xFFDDF0DE)),
                    _MiniCategory(Icons.medical_services, 'Health', Color(0xFFE5E0FC)),
                    _MiniCategory(Icons.inventory_2, 'Parcel', Color(0xFFFFE7B8)),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Color(0xFFFFE4D9),
                        child: Icon(Icons.delivery_dining,
                            color: orange),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Order on the way!',
                                style: TextStyle(
                                    color: navy,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12)),
                            Text('Your delivery is getting closer.',
                                style: TextStyle(
                                    color: grey, fontSize: 10)),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios,
                          size: 14, color: grey),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _categories(bool wide) {
    final items = [
      [Icons.restaurant_rounded, 'Food', 'Meals & restaurants'],
      [Icons.shopping_basket_rounded, 'Groceries', 'Daily essentials'],
      [Icons.medical_services_rounded, 'Pharmacy', 'Health & wellness'],
      [Icons.local_shipping_rounded, 'Parcels', 'Send anything'],
    ];

    return Container(
      key: servicesKey,
      padding: EdgeInsets.symmetric(
        horizontal: wide ? 70 : 24,
        vertical: 55,
      ),
      child: Column(
        children: [
          const Text(
            'ONE APP. MANY POSSIBILITIES.',
            style: TextStyle(
                color: orange,
                fontWeight: FontWeight.w900,
                fontSize: 11,
                letterSpacing: 1.5),
          ),
          const SizedBox(height: 12),
          const Text(
            'Whatever you need,\nwe deliver.',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: navy,
                fontWeight: FontWeight.w900,
                fontSize: 29,
                height: 1.2,
                letterSpacing: -1),
          ),
          const SizedBox(height: 30),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: wide ? 4 : 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: wide ? 1.25 : 1.05,
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              return Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFECE7E2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: pale,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(item[0] as IconData,
                          color: orange, size: 25),
                    ),
                    const SizedBox(height: 15),
                    Text(item[1] as String,
                        style: const TextStyle(
                            color: navy,
                            fontSize: 16,
                            fontWeight: FontWeight.w900)),
                    const SizedBox(height: 5),
                    Text(item[2] as String,
                        style: const TextStyle(
                            color: grey, fontSize: 11)),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _howItWorks(bool wide) {
    final steps = [
      [Icons.search_rounded, 'Choose your order', 'Browse your favourite stores and products.'],
      [Icons.shopping_cart_rounded, 'Place your order', 'Select what you need and confirm.'],
      [Icons.delivery_dining_rounded, 'Get it delivered', 'Sit back and receive it at your door.'],
    ];

    return Container(
      key: stepsKey,
      width: double.infinity,
      color: navy,
      padding: EdgeInsets.symmetric(
        horizontal: wide ? 70 : 24,
        vertical: 55,
      ),
      child: Column(
        children: [
          const Text(
            'SIMPLE AS 1, 2, 3',
            style: TextStyle(
                color: orange,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                fontSize: 11),
          ),
          const SizedBox(height: 12),
          const Text(
            'Your delivery journey.',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 35),
          Flex(
            direction: wide ? Axis.horizontal : Axis.vertical,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: List.generate(3, (index) {
              final step = steps[index];
              return ExpandedIfWide(
                wide: wide,
                child: Container(
                  margin: EdgeInsets.only(
                    bottom: wide ? 0 : 15,
                    right: wide ? 15 : 0,
                  ),
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: const Color(0xFF252D3D),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(step[0] as IconData,
                          color: orange, size: 32),
                      const SizedBox(height: 20),
                      Text('0${index + 1}',
                          style: const TextStyle(
                              color: orange,
                              fontWeight: FontWeight.w900)),
                      const SizedBox(height: 8),
                      Text(step[1] as String,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                      const SizedBox(height: 8),
                      Text(step[2] as String,
                          style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 12,
                              height: 1.5)),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _features(bool wide) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: wide ? 70 : 24,
        vertical: 55,
      ),
      child: Flex(
        direction: wide ? Axis.horizontal : Axis.vertical,
        children: [
          ExpandedIfWide(
            wide: wide,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('WHY QUICKIE?',
                    style: TextStyle(
                        color: orange,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        fontSize: 11)),
                SizedBox(height: 13),
                Text(
                  'Less waiting.\nMore living.',
                  style: TextStyle(
                      color: navy,
                      fontSize: 32,
                      height: 1.15,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1),
                ),
                SizedBox(height: 15),
                Text(
                  'We make everyday deliveries easier with '
                  'a simple experience designed around your time.',
                  style: TextStyle(
                      color: grey, fontSize: 14, height: 1.8),
                ),
              ],
            ),
          ),
          SizedBox(width: wide ? 50 : 0, height: wide ? 0 : 30),
          ExpandedIfWide(
            wide: wide,
            child: const Column(
              children: [
                _FeatureRow(Icons.bolt, 'Quick and convenient',
                    'A smooth experience from start to finish.'),
                SizedBox(height: 20),
                _FeatureRow(Icons.verified_user, 'Reliable delivery',
                    'Your orders matter. We deliver with care.'),
                SizedBox(height: 20),
                _FeatureRow(Icons.apps, 'Everything in one place',
                    'Food, essentials, health and more.'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cta(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
            horizontal: 25, vertical: 38),
        decoration: BoxDecoration(
          color: orange,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          children: [
            const Text(
              'Ready when you are.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Your next delivery is just a few taps away.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
            const SizedBox(height: 23),
            ElevatedButton(
              onPressed: () => _auth(context, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: navy,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                    horizontal: 28, vertical: 17),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Join Quickie  →',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _footer() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      child: const Column(
        children: [
          Text('quickie.',
              style: TextStyle(
                  color: navy,
                  fontSize: 25,
                  fontWeight: FontWeight.w900)),
          SizedBox(height: 8),
          Text(
            'Everything you need. Delivered.',
            style: TextStyle(color: grey, fontSize: 12),
          ),
          SizedBox(height: 15),
          Text(
            '© 2026 QUICKIE. ALL RIGHTS RESERVED.',
            style: TextStyle(
                color: grey,
                fontSize: 9,
                letterSpacing: 1.2),
          ),
        ],
      ),
    );
  }

  void _auth(BuildContext context, bool signup) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AuthPage(signup: signup),
      ),
    );
  }

  void _scroll(BuildContext context, String section) {
  final key = section == 'services' ? servicesKey : stepsKey;
  final target = key.currentContext;

  if (target != null) {
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }
}

  ButtonStyle _buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: orange,
      foregroundColor: Colors.white,
      elevation: 0,
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 17,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}

// ---------------- REUSABLE WIDGETS ----------------

class ExpandedIfWide extends StatelessWidget {
  final bool wide;
  final Widget child;

  const ExpandedIfWide({
    super.key,
    required this.wide,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return wide ? Expanded(child: child) : child;
  }
}

class _TrustItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _TrustItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: orange, size: 17),
        const SizedBox(width: 7),
        Text(text,
            style: const TextStyle(
                color: navy,
                fontWeight: FontWeight.w600,
                fontSize: 11)),
      ],
    );
  }
}

class _MiniCategory extends StatelessWidget {
  final IconData icon;
  final String name;
  final Color color;

  const _MiniCategory(this.icon, this.name, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: navy, size: 23),
          ),
          const SizedBox(height: 7),
          Text(name,
              style: const TextStyle(
                  color: navy,
                  fontSize: 10,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureRow(this.icon, this.title, this.description);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: pale,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: orange, size: 25),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      color: navy,
                      fontSize: 14,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(description,
                  style: const TextStyle(
                      color: grey, fontSize: 11)),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------------- LOGIN / SIGNUP ----------------

class AuthPage extends StatefulWidget {
  final bool signup;

  const AuthPage({super.key, required this.signup});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  bool obscure = true;

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final signup = widget.signup;

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        title: const Text('quickie.',
            style: TextStyle(
                color: navy,
                fontWeight: FontWeight.w900)),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: orange,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.bolt,
                      color: Colors.white, size: 32),
                ),
                const SizedBox(height: 25),
                Text(
                  signup ? 'Create your account.' : 'Welcome back.',
                  style: const TextStyle(
                      color: navy,
                      fontSize: 29,
                      fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 9),
                Text(
                  signup
                      ? 'Join Quickie. Your city is waiting.'
                      : 'Log in to continue your Quickie journey.',
                  style: const TextStyle(color: grey),
                ),
                const SizedBox(height: 30),
                if (signup) ...[
                  _input('Full name', name, Icons.person_outline),
                  const SizedBox(height: 17),
                ],
                _input('Email address', email, Icons.email_outlined),
                const SizedBox(height: 17),
                TextField(
                  controller: password,
                  obscureText: obscure,
                  decoration: _decoration(
                    'Password',
                    Icons.lock_outline,
                  ).copyWith(
                    suffixIcon: IconButton(
                      onPressed: () =>
                          setState(() => obscure = !obscure),
                      icon: Icon(obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 53,
                  child: ElevatedButton(
                    onPressed: () {
                      if (email.text.trim().isEmpty ||
                          password.text.isEmpty ||
                          (signup && name.text.trim().isEmpty)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Please fill in all fields.')),
                        );
                        return;
                      }

                      if (!email.text.contains('@')) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Enter a valid email address.')),
                        );
                        return;
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            signup
                                ? 'Signup demo completed!'
                                : 'Login demo completed!',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      signup ? 'Create account' : 'Log in',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AuthPage(signup: !signup),
                        ),
                      );
                    },
                    child: Text(
                      signup
                          ? 'Already registered? Log in'
                          : "Don't have an account? Sign up",
                      style: const TextStyle(
                          color: navy,
                          fontWeight: FontWeight.bold),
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

  Widget _input(
      String label, TextEditingController controller, IconData icon) {
    return TextField(
      controller: controller,
      decoration: _decoration(label, icon),
    );
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: grey),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide.none,
      ),
    );
  }
}
