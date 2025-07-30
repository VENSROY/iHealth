import 'package:flutter/material.dart';
import 'package:m_task/search_Screen.dart';
import 'package:m_task/pharmacy.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen()),
  );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = [
    const HomeContent(),
    const Center(child: Text('Cart Page')),
    const InboxScreen(), // This now correctly shows the Inbox screen
    //Account Page
    const Padding(
      padding: EdgeInsets.only(top: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(radius: 40, backgroundColor: Colors.grey),
          SizedBox(height: 10),
          Text(
            "Amber Hania",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text(
            "+1332 288 69 208",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          SizedBox(height: 30),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InfoColumn(
                  icon: Icons.medical_services_outlined,
                  label: "Saved Doctors",
                ),
                InfoColumn(
                  icon: Icons.article_outlined,
                  label: "Saved Articles",
                ),
                InfoColumn(icon: Icons.favorite_border, label: "Health Diary"),
              ],
            ),
          ),
          SizedBox(height: 20),
          Divider(indent: 20, endIndent: 20),
          ListTile(
            leading: Icon(Icons.calendar_month_outlined, color: Colors.green),
            title: Text('Appointments'),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
          Divider(indent: 20, endIndent: 20),
          ListTile(
            leading: Icon(Icons.medication_outlined, color: Colors.green),
            title: Text('Pills Reminder'),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
          Divider(indent: 20, endIndent: 20),
          ListTile(
            leading:
            Icon(Icons.medical_services_outlined, color: Colors.green),
            title: Text('My Doctors'),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
          Divider(indent: 20, endIndent: 20),
          ListTile(
            leading:
            Icon(Icons.monetization_on_outlined, color: Colors.green),
            title: Text('Insurance Plan'),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
        ],
      ),
    ),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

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
      drawer: Drawer(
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
                  Text(
                    "Amber Hania",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "+1332 288 69 208",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.error, color: Colors.green),
              title: Text('About us'),
            ),
            ListTile(
              leading: Icon(Icons.vaccines, color: Colors.green),
              title: Text('Online Pharmacy'),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.green),
              title: Text('Home Nursing Care'),
            ),
            ListTile(
              leading: Icon(Icons.elderly, color: Colors.green),
              title: Text('Elderly Care'),
            ),
            ListTile(
              leading: Icon(Icons.science_outlined, color: Colors.green),
              title: Text('Laboratory Collection'),
            ),
            ListTile(
              leading: Icon(Icons.more_vert, color: Colors.green),
              title: Text('All Services'),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.share, color: Colors.green),
              title: Text('Tell your friend'),
            ),
            ListTile(
              leading: Icon(Icons.ice_skating_outlined, color: Colors.green),
              title: Text('Feedback & Contact us'),
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}

class InfoColumn extends StatelessWidget {
  final IconData icon;
  final String label;

  const InfoColumn({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: Colors.white,
          child: Icon(icon, color: Colors.black54, size: 28),
        ),
        const SizedBox(height: 8),
        Text(label),
      ],
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SearchScreen()),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: const [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 10),
                  Text(
                    "Search for pharmacy",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const ServiceCard(
            title: "Pharmacy",
            subtitle: "Get verified medicines.",
          ),
          const ServiceCard(
            title: "Consult Doctor",
            subtitle: "Advice from skilled doctor.",
          ),
          const ServiceCard(
            title: "Lab tests",
            subtitle: "Top diagnostics near you.",
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Doctors nearby you",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text("See all", style: TextStyle(color: Colors.green)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                DoctorCard(
                  name: "Dr. VenuGopal Jangid",
                  specialization: "Internal Application Dev, Flutter",
                  qualification: "MCA, BCA, 12TH Pass (Pipar), ",
                  rating: 4,
                  reviews: 19,
                ),
                DoctorCard(
                  name: "Dr. Steave James",
                  specialization:
                  "Diabetologist, General Physician, Endocrinologist",
                  qualification: "M.B.B.S, MRCP (UK), MRCP (London)",
                  rating: 5,
                  reviews: 12,
                ),
                DoctorCard(
                  name: "Dr. Renuka Aptay",
                  specialization: "Internal Medicine Specialist, Urologist",
                  qualification: "MBBS, MCPS, MRCGP (UK), MOH (UAE)",
                  rating: 4,
                  reviews: 19,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String title, subtitle;

  const ServiceCard({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              if (title == "Pharmacy") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const PharmacyProduct()),
                );
              }
            },
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFE9F8EF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Get",
                style: TextStyle(color: Colors.green),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DoctorCard extends StatelessWidget {
  final String name, specialization, qualification;
  final int rating;
  final int reviews;

  const DoctorCard({
    super.key,
    required this.name,
    required this.specialization,
    required this.qualification,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const CircleAvatar(radius: 32, backgroundColor: Colors.grey),
          const SizedBox(height: 12),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            specialization,
            style: const TextStyle(fontSize: 11),
            textAlign: TextAlign.center,
          ),
          Text(
            qualification,
            style: const TextStyle(fontSize: 11),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ...List.generate(
                5,
                    (index) => Icon(
                  Icons.star,
                  size: 16,
                  color: index < rating ? Colors.amber : Colors.grey,
                ),
              ),
              const SizedBox(width: 4),
              Text("($reviews)", style: const TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

// --- NEW WIDGETS FOR THE INBOX SCREEN ---

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  final List<Map<String, dynamic>> inboxData = const [
    {
      'name': 'Dr. ruth merry',
      'message': 'Check the prescription...',
      'time': '5:00',
      'isOnline': true,
    },
    {
      'name': 'Sita pharmacy',
      'message': 'Neque porro quisquam est',
      'time': '5:00',
      'isOnline': false,
    },
    {
      'name': 'Amenis pharmacy',
      'message': 'est qui dolorem ipsum',
      'time': '6:00',
      'isOnline': false,
    },
    {
      'name': 'Red lab',
      'message': 'quia dolor sit amet',
      'time': '8:00',
      'isOnline': true,
    },
    {
      'name': 'Ahar Pharma',
      'message': 'quia dolor sit amet',
      'time': '9:00',
      'isOnline': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          const Text(
            'Inbox',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black,),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: inboxData.length,
              itemBuilder: (context, index) {
                final item = inboxData[index];
                return InboxListItem(
                  name: item['name'],
                  message: item['message'],
                  time: item['time'],
                  isOnline: item['isOnline'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class InboxListItem extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final bool isOnline;

  const InboxListItem({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.isOnline,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Stack(
              children: [
                if (isOnline)
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.grey,
                  )
                else
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                if (isOnline)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      height: 16,
                      width: 16,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
            ),
            Text(
              time,
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
