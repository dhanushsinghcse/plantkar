import 'package:flutter/material.dart';
import '../config.dart';
import '../services/api_service.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'recommend_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _cards = [
    ['Soil Type', Icons.landscape, 'Pick your soil - clay, sandy, loamy, silt, black or red. Each soil suits different crops.'],
    ['Season', Icons.calendar_month, 'Choose the month you plan to sow. Timing decides yield and profit.'],
    ['Weather', Icons.cloud, 'Humid, dense or normal - tell us how your climate feels.'],
    ['Water Supply', Icons.water_drop, 'Twice a day, once a day, or every two days - we match crops to your water.'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        title: const Text('PlantKar', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, size: 30),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ApiService.logout();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
            },
          ),
        ],
      ),
      body: Stack(fit: StackFit.expand, children: [
        // ---- plant background ----
        Image.network(
          AppConfig.plantBg,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)]),
            ),
            child: const Center(child: Icon(Icons.eco, size: 160, color: Colors.white24)),
          ),
        ),
        Container(color: Colors.black.withOpacity(0.30)),

        SafeArea(
          child: Column(children: [
            const SizedBox(height: 12),
            // ---- top containers with description ----
            SizedBox(
              height: 170,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _cards.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (_, i) => Container(
                  width: 220,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.88),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8)],
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Icon(_cards[i][1] as IconData, color: const Color(0xFF2E7D32)),
                      const SizedBox(width: 8),
                      Text(_cards[i][0] as String,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ]),
                    const SizedBox(height: 8),
                    Expanded(child: Text(_cards[i][2] as String, style: const TextStyle(fontSize: 13))),
                  ]),
                ),
              ),
            ),
            const Spacer(),
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(20)),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('Grow for passion. Grow for profit.',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                const Text(
                    'Built for local farmers, small-scale farmers and home gardeners. Tell us your soil, month, weather and water - we suggest the best crops.',
                    textAlign: TextAlign.center),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity, height: 50,
                  child: FilledButton.icon(
                    icon: const Icon(Icons.search),
                    label: const Text('Get Crop Advice', style: TextStyle(fontSize: 17)),
                    onPressed: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const RecommendScreen())),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ]),
    );
  }
}
