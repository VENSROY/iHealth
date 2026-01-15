import 'package:flutter/material.dart';
import 'package:m_task/search_Screen.dart';
import 'package:m_task/pharmacy.dart';
import 'package:provider/provider.dart';
import 'providers/app_navigation_provider.dart';
import 'providers/home_provider.dart';
import 'providers/inbox_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final List<Widget> _pages = [const HomeContent(), const Center(child: Text('Cart Page')), const InboxScreen(), const AccountPage()];

  @override
  Widget build(BuildContext context) {
    final navProvider = Provider.of<AppNavigationProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: Builder(builder: (context) => IconButton(icon: const Icon(Icons.menu, color: Colors.black), onPressed: () => Scaffold.of(context).openDrawer())),
        centerTitle: true,
        title: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.add, color: Colors.green), SizedBox(width: 4), Text("iHealth", style: TextStyle(color: Colors.black))]),
        actions: const [Padding(padding: EdgeInsets.only(right: 10), child: Icon(Icons.notifications, color: Colors.black))],
      ),
      drawer: const AppDrawer(),
      body: _pages[navProvider.selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navProvider.selectedIndex,
        onTap: navProvider.setIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Account'),
        ],
      ),
    );
  }
}

// Sub-Pages and Widgets for HomeScreen
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<HomeProvider>(context).user;
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(top: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(radius: 40, backgroundColor: Colors.grey),
            const SizedBox(height: 10),
            Text(user.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(user.phone, style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 30),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                InfoColumn(icon: Icons.medical_services_outlined, label: "Saved Doctors"),
                InfoColumn(icon: Icons.article_outlined, label: "Saved Articles"),
                InfoColumn(icon: Icons.favorite_border, label: "Health Diary"),
              ]),
            ),
            const SizedBox(height: 20),
            const Divider(indent: 20, endIndent: 20),
           Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  child: Column(
                    children: [
                      const ListTile(
                        leading: Icon(Icons.calendar_month_outlined, color: Colors.green),
                        title: Text('Appointments'),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16),
                      ),
                      Divider(),
                      const ListTile(
                        leading: Icon(Icons.calendar_month_outlined, color: Colors.green),
                        title: Text('Pills Reminder'),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16),
                      ),
                      Divider(),
                      const ListTile(
                        leading: Icon(Icons.calendar_month_outlined, color: Colors.green),
                        title: Text('My Doctor'),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16),
                      ),
                      Divider(),
                      const ListTile(
                        leading: Icon(Icons.calendar_month_outlined, color: Colors.green),
                        title: Text('Insurance'),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16),
                      ),

                    ],
                  ),
                ),
              ),
      
      
          ],
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<HomeProvider>(context, listen: false).user;
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.white),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const CircleAvatar(radius: 32, backgroundColor: Colors.grey),
              const SizedBox(height: 10),
              Text(user.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(user.phone, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ]),
          ),
          const ListTile(
              leading: Icon(Icons.error, color: Colors.green), title: Text('About us')),
          const ListTile(
              leading: Icon(Icons.vaccines, color: Colors.green), title: Text('Online Pharmacy')),
          const ListTile(
              leading: Icon(Icons.home_repair_service, color: Colors.green), title: Text('Home Nursing Care')),
          const ListTile(
              leading: Icon(Icons.elderly_sharp, color: Colors.green), title: Text('Elderly Care')),
          const ListTile(
              leading: Icon(Icons.science_outlined, color: Colors.green), title: Text('Laboratory Collection')),
          const ListTile(
              leading: Icon(Icons.more_vert, color: Colors.green), title: Text('All Services')),

          Divider(),

          const ListTile(
              leading: Icon(Icons.share, color: Colors.green), title: Text('Tell your friend')),
          const ListTile(
              leading: Icon(Icons.message_outlined, color: Colors.green), title: Text('Feedback & Contact')),

        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});
  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SearchScreen())),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
              child: const Row(children: [Icon(Icons.search, color: Colors.grey), SizedBox(width: 10), Text("Search for pharmacy", style: TextStyle(color: Colors.grey, fontSize: 16))]),
            ),
          ),
          const SizedBox(height: 20),
          ServiceCard(title: "Pharmacy", subtitle: "Get verified medicines.", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PharmacyProduct()))),
          const ServiceCard(title: "Consult Doctor", subtitle: "Advice from skilled doctor."),
          const ServiceCard(title: "Lab tests", subtitle: "Top diagnostics near you."),
          const SizedBox(height: 30),
          const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Doctors nearby you", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text("See all", style: TextStyle(color: Colors.green))]),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: homeProvider.doctors.length,
              itemBuilder: (context, index) => DoctorCard(doctor: homeProvider.doctors[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final inboxProvider = Provider.of<InboxProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          const Text('Inbox', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black)),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: inboxProvider.messages.length,
              itemBuilder: (context, index) => InboxListItem(message: inboxProvider.messages[index]),
            ),
          ),
        ],
      ),
    );
  }
}

// Reusable Widgets used in home.dart
class InfoColumn extends StatelessWidget {
  final IconData icon;
  final String label;
  const InfoColumn({super.key, required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Column(children: [CircleAvatar(radius: 32, backgroundColor: Colors.white, child: Icon(icon, color: Colors.black54, size: 28)), const SizedBox(height: 8), Text(label)]);
}

class ServiceCard extends StatelessWidget {
  final String title, subtitle;
  final VoidCallback? onTap;
  const ServiceCard({super.key, required this.title, required this.subtitle, this.onTap});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(width: 56, height: 56, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(12))),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
              const SizedBox(height: 4),
              Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
            ]),
          ),
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(color: const Color(0xFFE9F8EF), borderRadius: BorderRadius.circular(20)),
              child: const Text("Get", style: TextStyle(color: Colors.green)),
            ),
          ),
        ],
      ),
    );
  }
}

class DoctorCard extends StatelessWidget {
  final Doctor doctor;
  const DoctorCard({super.key, required this.doctor});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          const CircleAvatar(radius: 32, backgroundColor: Colors.grey),
          const SizedBox(height: 12),
          Text(doctor.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), textAlign: TextAlign.center),
          const SizedBox(height: 4),
          Text(doctor.specialization, style: const TextStyle(fontSize: 11), textAlign: TextAlign.center),
          Text(doctor.qualification, style: const TextStyle(fontSize: 11), textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [...List.generate(5, (index) => Icon(Icons.star, size: 16, color: index < doctor.rating ? Colors.amber : Colors.grey)), const SizedBox(width: 4), Text("(${doctor.reviews})", style: const TextStyle(fontSize: 12))]),
        ],
      ),
    );
  }
}

class InboxListItem extends StatelessWidget {
  final InboxMessage message;
  const InboxListItem({super.key, required this.message});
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
            Stack(children: [
              message.isOnline ? const CircleAvatar(radius: 28, backgroundColor: Colors.grey) : Container(width: 56, height: 56, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(12))),
              if (message.isOnline) Positioned(bottom: 0, right: 0, child: Container(height: 16, width: 16, decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)))),
            ]),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(message.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(message.message, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
              ]),
            ),
            Text(message.time, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          ],
        ),
      ),
    );
  }
}