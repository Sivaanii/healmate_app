import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color primaryGreen = Color(0xFF2F6F5E);
  static const Color lightGreen = Color(0xFFAED9C4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _buildBottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              const SizedBox(height: 16),
              _buildSearchBar(),
              const SizedBox(height: 20),
              _buildGreeting(),
              const SizedBox(height: 20),
              _buildHealthSnapshotCard(),
              const SizedBox(height: 20),
              _buildRemindersCard(),
              const SizedBox(height: 20),
              _buildHealthTipCard(),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────── TOP BAR ─────────────────

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Icon(Icons.menu, size: 26),
        Row(
          children: const [
            Icon(Icons.notifications_none, size: 26),
            SizedBox(width: 16),
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey,
            ),
          ],
        ),
      ],
    );
  }

  // ───────────────── SEARCH BAR ─────────────────

  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // ───────────────── GREETING ─────────────────

  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Hello, John',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Your vitals look good today',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  // ───────────────── HEALTH SNAPSHOT ─────────────────

  Widget _buildHealthSnapshotCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              height: 70,
              width: 70,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: lightGreen,
              ),
              child: const Icon(
                Icons.favorite,
                color: primaryGreen,
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Daily Health Snapshot',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('Heart Rate: 72 bpm'),
                  Text('BP: 118 / 78'),
                  Text('Sleep: 6h 20m'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────── REMINDERS ─────────────────

  Widget _buildRemindersCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: lightGreen,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Reminders',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 12),
          Text('• 8:00 PM – Take Vitamin D',
              style: TextStyle(color: Colors.white)),
          SizedBox(height: 6),
          Text('• Tomorrow – Doctor appointment',
              style: TextStyle(color: Colors.white)),
          SizedBox(height: 6),
          Text('• Missed – Blood sugar log',
              style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  // ───────────────── HEALTH TIP ─────────────────

  Widget _buildHealthTipCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: const [
            Icon(Icons.lightbulb_outline, color: primaryGreen),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Try to drink a glass of water right after waking up. It helps digestion.',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────── BOTTOM NAV ─────────────────

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: primaryGreen,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people),
          label: 'Consultations',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.add_circle, size: 36),
          label: 'Quick Add',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.checklist),
          label: 'Tasks',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite),
          label: 'Heal AI',
        ),
      ],
    );
  }
}
