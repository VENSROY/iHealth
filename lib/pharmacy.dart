import 'package:flutter/material.dart';
import 'package:m_task/home.dart';
import 'package:provider/provider.dart';
import 'providers/pharmacy_provider.dart';

class PharmacyProduct extends StatelessWidget {
  const PharmacyProduct({super.key});

  @override
  Widget build(BuildContext context) {
    final pharmacyProvider = Provider.of<PharmacyProvider>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.add, color: Colors.green), SizedBox(width: 4), Text("iHealth", style: TextStyle(color: Colors.black))]),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pharmacyProvider.pharmacies.length,
        itemBuilder: (context, index) {
          final pharmacy = pharmacyProvider.pharmacies[index];
          return PharmacyCard(
            name: pharmacy.name,
            address: pharmacy.address,
            distance: pharmacy.distance,
          );
        },
      ),
    );
  }
}

class PharmacyCard extends StatelessWidget {
  final String name, address, distance;

  const PharmacyCard({super.key, required this.name, required this.address, required this.distance});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PharmacyDetailScreen())),
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(width: 64, height: 64, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(12))),
              const SizedBox(width: 16),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(address, style: const TextStyle(fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(distance, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PharmacyDetailScreen extends StatelessWidget {
  const PharmacyDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.of(context).pop()),
        centerTitle: true,
        title: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.add, color: Colors.green), SizedBox(width: 4), Text("iHealth", style: TextStyle(color: Colors.black))]),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PharmacyCard(
                name: 'Sita Pharmacy', address: 'd/9 address, kopal nagar\nKarachi',
                distance: '45 KM away'),
            const SizedBox(height: 16),
            const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              ActionButton(icon: Icons.directions, label: "Directions"),
              ActionButton(icon: Icons.chat_bubble_outline, label: "Chat"),
              ActionButton(icon: Icons.call_outlined, label: "Call"),
            ]),
            const SizedBox(height: 24),
            const Text("Products", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const ProductGrid(),
          ],
        ),
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const ActionButton({super.key, required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(foregroundColor: Colors.black54, side: BorderSide(color: Colors.grey.shade300), shape: const StadiumBorder()));
}

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  final List<String> products = const ['Covid-19', 'Blood pressure', 'Pain killers', 'Stomach', 'Epiapcy', 'Pancreatics', 'Nuero pill', 'Immune System', 'Other'];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 0.9),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Expanded(child: Container(decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(12)))),
            const SizedBox(height: 8),
            Text(products[index]),
          ],
        );
      },
    );
  }
}