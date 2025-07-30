import 'package:flutter/material.dart';
import 'package:m_task/home.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// --- Placeholder Screens for Navigation ---

class DirectionsScreen extends StatelessWidget {
  const DirectionsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Directions")),
      body: const
      Center(child: Text("Google map")
      // GoogleMap(
      //   initialCameraPosition: CameraPosition(
      //     // Coordinates for Jodhpur Cyber Park
      //     target: LatLng(26.2445, 73.0016),
      //     zoom: 15.0, // A closer zoom level
      //   ),
      //   markers: {
      //     Marker(
      //       markerId: MarkerId('jodhpurCyberPark'),
      //       position: LatLng(26.2445, 73.0016),
      //       infoWindow: InfoWindow(title: 'Jodhpur Cyber Park'), // Updated marker title
      //     ),
      //   },
      //   myLocationEnabled: true,
      //   myLocationButtonEnabled: true,
      //   onMapCreated: (GoogleMapController controller) {
      //     // Controller for the map
      //   },
      // ),
       ),
    );
  }
}

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Call")),
      body: const Center(child: Text("Call Screen")),
    );
  }
}


void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PharmacyProduct(),
    ),
  );
}

class PharmacyProduct extends StatefulWidget {
  const PharmacyProduct({super.key});

  @override
  State<PharmacyProduct> createState() => _PharmacyProductState();
}

class _PharmacyProductState extends State<PharmacyProduct> {
  // The _pages list is simplified as there is no bottom navigation
  static final List<Widget> _pages = [
    const HomeContent(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.add, color: Colors.green),
            SizedBox(width: 4),
            Text("iHealth", style: TextStyle(color: Colors.black)),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.notifications, color: Colors.black),
          )
        ],
      ),
      drawer: const AppDrawer(),
      // The body now always shows the first page (HomeContent)
      body: _pages[0],
    );
  }
}

// --- Reusable Widgets ---

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: const [
          DrawerHeader(
            padding: EdgeInsets.only(left: 40, top: 10),
            decoration: BoxDecoration(color: Colors.white),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(radius: 32, backgroundColor: Colors.grey),
                SizedBox(height: 10),
                Text("Amber Hania",
                    style:
                    TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text("+1332 288 69 208",
                    style:
                    TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          ListTile(
              leading: Icon(Icons.error, color: Colors.green),
              title: Text('About us')),
          ListTile(
              leading: Icon(Icons.vaccines, color: Colors.green),
              title: Text('Online Pharmacy')),
        ],
      ),
    );
  }
}

// --- Page Content Widgets ---

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        PharmacyCard(
          name: 'Sita Pharmacy',
          address: 'd/9 address, kopal nagar\nKarachi',
          distance: '45 KM away',
        ),
        PharmacyCard(
          name: 'GoSita Pharmacy',
          address: 'd/9 address, kapal nagar\nKarachi',
          distance: '90 KM away',
        ),
        PharmacyCard(
          name: 'Laila Pharmacy',
          address: 'd/9 address, kapal nagar\nKarachi',
          distance: '45 KM away',
        ),
        PharmacyCard(
          name: 'Rmasta Pharmacy',
          address: 'd/9 address, kapal nagar\nKarachi',
          distance: '5 KM away',
        ),
        PharmacyCard(
          name: 'Sita Pharmacy',
          address: 'd/9 address, kopal nagar\nKarachi',
          distance: '45 KM away',
        ),
        PharmacyCard(
          name: 'GoSita Pharmacy',
          address: 'd/9 address, kapal nagar\nKarachi',
          distance: '90 KM away',
        ),
        PharmacyCard(
          name: 'Laila Pharmacy',
          address: 'd/9 address, kapal nagar\nKarachi',
          distance: '45 KM away',
        ),
        PharmacyCard(
          name: 'Rmasta Pharmacy',
          address: 'd/9 address, kapal nagar\nKarachi',
          distance: '5 KM away',
        ),
      ],
    );
  }
}

// --- Pharmacy Card and Detail Screen ---

class PharmacyCard extends StatelessWidget {
  final String name, address, distance;

  const PharmacyCard({
    super.key,
    required this.name,
    required this.address,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PharmacyDetailScreen()),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)
                    ),
                    const SizedBox(height: 4),
                    Text(address, style: const TextStyle(fontSize: 13)),
                    const SizedBox(height: 4),
                    Text(distance,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.grey)
                    ),
                  ],
                ),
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.add, color: Colors.green),
            SizedBox(width: 4),
            Text("iHealth", style: TextStyle(color: Colors.black)),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.notifications_none, color: Colors.black),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PharmacyCard(
              name: 'Sita Pharmacy',
              address: 'd/9 address, kopal nagar\nKarachi',
              distance: '45 KM away',
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ActionButton(
                  icon: Icons.directions,
                  label: "Directions",
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const DirectionsScreen()));
                  },
                ),
                ActionButton(
                  icon: Icons.chat_bubble_outline,
                  label: "Chat",
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const InboxScreen()));
                  },
                ),
                ActionButton(
                  icon: Icons.call_outlined,
                  label: "Call",
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const CallScreen()));
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              "Products",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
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
  final VoidCallback? onPressed; // Made onPressed optional

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed, // Optional parameter
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.black54,
        side: BorderSide(color: Colors.grey.shade300),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
      ),
    );
  }
}

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  final List<String> products = const [
    'Covid-19', 'Blood pressure', 'Pain killers',
    'Stomach', 'Epiapcy', 'Pancreatics',
    'Nuero pill', 'Immune System', 'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.9,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(products[index]),
          ],
        );
      },
    );
  }
}
