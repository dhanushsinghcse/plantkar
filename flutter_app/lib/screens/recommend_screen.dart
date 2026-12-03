import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RecommendScreen extends StatefulWidget {
  const RecommendScreen({super.key});
  @override
  State<RecommendScreen> createState() => _RecommendScreenState();
}

class _RecommendScreenState extends State<RecommendScreen> {
  static const soils = ['Clay', 'Sandy', 'Loamy', 'Silt', 'Black', 'Red'];
  static const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  static const weathers = ['Humid', 'Dense', 'Normal'];
  static const waters = ['Twice a day', 'Once a day', 'Every 2 days'];

  String soil = 'Loamy';
  String month = months[DateTime.now().month - 1];
  String weather = 'Normal';
  String water = 'Once a day';
  bool loading = false;
  List<dynamic> crops = [];
  bool? exact;

  Future<void> _search() async {
    setState(() => loading = true);
    final r = await ApiService.recommend(soil, month, weather, water);
    if (!mounted) return;
    setState(() {
      loading = false;
      if (r.success) {
        crops = r.data['crops'];
        exact = r.data['exact'];
      }
    });
    if (!r.success) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(r.message)));
    }
  }

  Widget _chips(String title, List<String> items, String value, ValueChanged<String> onPick) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 6),
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
      Wrap(
        spacing: 8,
        runSpacing: 4,
        children: items
            .map((e) => ChoiceChip(
                label: Text(e), selected: value == e, onSelected: (_) => setState(() => onPick(e))))
            .toList(),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crop Advice')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _chips('1. Soil type', soils, soil, (v) => soil = v),
        _chips('2. Month of sowing', months, month, (v) => month = v),
        _chips('3. Weather nature', weathers, weather, (v) => weather = v),
        _chips('4. Water supply', waters, water, (v) => water = v),
        const SizedBox(height: 18),
        SizedBox(
          height: 50,
          child: FilledButton.icon(
            onPressed: loading ? null : _search,
            icon: loading
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.eco),
            label: const Text('Find best crops', style: TextStyle(fontSize: 17)),
          ),
        ),
        if (exact == false)
          const Padding(
            padding: EdgeInsets.only(top: 14),
            child: Text('No perfect match - showing the closest options.',
                style: TextStyle(color: Colors.orange)),
          ),
        const SizedBox(height: 10),
        ...crops.map((c) => Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(
                        child: Text(c['name'],
                            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold))),
                    Chip(label: Text('${c['score']}% match')),
                  ]),
                  Text(c['description']),
                  const SizedBox(height: 8),
                  Wrap(spacing: 6, children: [
                    Chip(avatar: const Icon(Icons.currency_rupee, size: 16), label: Text('${c['profit_level']} profit')),
                    Chip(avatar: const Icon(Icons.water_drop, size: 16), label: Text(c['water'])),
                  ]),
                  if ((c['why'] as List).isNotEmpty)
                    Text('✓ ${(c['why'] as List).join('  ✓ ')}',
                        style: const TextStyle(color: Color(0xFF2E7D32), fontSize: 13)),
                  const SizedBox(height: 6),
                  Text('Tip: ${c['tips']}', style: const TextStyle(fontStyle: FontStyle.italic)),
                ]),
              ),
            )),
      ]),
    );
  }
}
