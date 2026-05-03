import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Ditambahkan untuk fitur Exit
import 'dart:math';

void main() {
  runApp(const QuranApp());
}

// ==========================================
// 1. DEFINISI WARNA & TEMA UTAMA
// ==========================================
class AppColors {
  static const Color primary = Color(0xFF672CBC);
  static const Color textDark = Color(0xFF240F4F);
  static const Color textLight = Color(0xFF8789A3);
  static const Color orange = Color(0xFFF9B091);
  static const Color background = Color(0xFFFFFFFF);
  static const Color cardGradientStart = Color(0xFFDF98FA);
  static const Color cardGradientEnd = Color(0xFF9055FF);
  static const Color navInactive = Color(0xFFAAA5B8);

  static const Color bannerStart = Color(0xFF9D3988);
  static const Color bannerEnd = Color(0xFF4A154B);
  static const Color appBackground = Color(0xFFFAFAFC);
}

class QuranApp extends StatelessWidget {
  const QuranApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Revaya Prayer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.bannerStart,
        scaffoldBackgroundColor: AppColors.appBackground,
        fontFamily: 'Poppins',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.appBackground,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.textLight),
          titleTextStyle: TextStyle(
            color: AppColors.bannerStart,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ==========================================
// 2. SCREEN 1: SPLASH / ONBOARDING SCREEN
// ==========================================
class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Revaya Prayer',
                style: TextStyle(
                    color: AppColors.bannerStart,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'Learn Quran and\nRecite once everyday',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textLight, fontSize: 18),
              ),
              const SizedBox(height: 48),
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    height: 450,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.bannerStart, AppColors.bannerEnd],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                            color: AppColors.bannerStart.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 8))
                      ],
                    ),
                    child: const Center(
                      child: Icon(Icons.mosque, color: Colors.white, size: 140),
                    ),
                  ),
                  Positioned(
                    bottom: -25,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const MainNavigationScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 16),
                        decoration: BoxDecoration(
                            color: AppColors.bannerStart,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                  color: AppColors.bannerStart.withOpacity(0.4),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5))
                            ]),
                        child: const Text(
                          'Get Started',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 3. MAIN NAVIGATION BAR & FLOATING BUTTON
// ==========================================
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({Key? key}) : super(key: key);

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DashboardScreen(),
    const QuranContentScreen(),
    const ToolsScreen(),
    const CalendarScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: AppColors.bannerStart),
              child: Text('Menu',
                  style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Pengaturan'),
                onTap: () => Navigator.pop(context)),
            ListTile(
                leading: const Icon(Icons.exit_to_app, color: Colors.red),
                title:
                    const Text('Keluar', style: TextStyle(color: Colors.red)),
                onTap: () {
                  SystemNavigator.pop();
                }),
          ],
        ),
      ),
      appBar: _selectedIndex == 1
          ? AppBar(
              leading: Builder(
                builder: (context) => IconButton(
                    icon: const Icon(Icons.sort,
                        color: AppColors.textLight, size: 28),
                    onPressed: () => Scaffold.of(context).openDrawer()),
              ),
              title: const Text('Revaya Prayer'),
              actions: [
                IconButton(
                    icon: const Icon(Icons.search,
                        color: AppColors.textLight, size: 28),
                    onPressed: () {}),
              ],
            )
          : null,
      body: _pages[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.bannerStart,
        elevation: 4,
        onPressed: () {
          setState(() {
            _selectedIndex = 2;
          });
        },
        child: const Icon(Icons.explore, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: _buildCustomBottomNav(),
    );
  }

  Widget _buildCustomBottomNav() {
    return Container(
      padding: EdgeInsets.only(
          top: 16, bottom: 16 + MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -10)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(0, Icons.home_rounded),
          _buildNavItem(1, Icons.menu_book_rounded),
          _buildNavItem(2, Icons.grid_view_rounded),
          _buildNavItem(3, Icons.calendar_month_rounded),
          _buildNavItem(4, Icons.person_rounded),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                color:
                    isSelected ? AppColors.bannerStart : AppColors.navInactive,
                size: 28),
            const SizedBox(height: 6),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: isSelected ? 1.0 : 0.0,
              child: Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                    color: AppColors.bannerStart, shape: BoxShape.circle),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 4. LAYAR TOOLS
// ==========================================
class ToolsScreen extends StatelessWidget {
  const ToolsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        backgroundColor: AppColors.appBackground,
        elevation: 0,
        centerTitle: true,
        title: const Text('Tools',
            style: TextStyle(
                color: AppColors.textDark,
                fontSize: 20,
                fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        children: [
          _buildToolCard(
              title: 'Mosque Finder',
              subtitle: 'find your nearest mosque',
              buttonText: 'Find',
              icon: Icons.mosque_rounded,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Membuka Mosque Finder...')));
              }),
          const SizedBox(height: 16),
          _buildToolCard(
              title: 'Qibla Compass',
              subtitle: 'get direction of the qibla',
              buttonText: 'Get direction',
              icon: Icons.explore_rounded,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QiblaScreen()),
                );
              }),
          const SizedBox(height: 16),
          _buildToolCard(
              title: 'Halal Finder',
              subtitle: 'find halal products',
              buttonText: 'Find',
              icon: Icons.menu_book_rounded,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Membuka Halal Finder...')));
              }),
          const SizedBox(height: 24),
          _buildComingSoonCard(),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildToolCard({
    required String title,
    required String subtitle,
    required String buttonText,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
              colors: [AppColors.bannerStart, AppColors.bannerEnd],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight),
          boxShadow: [
            BoxShadow(
                color: AppColors.bannerStart.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 8))
          ]),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Stack(
            children: [
              Positioned(
                  right: -20,
                  bottom: -20,
                  child: Icon(icon,
                      color: Colors.white.withOpacity(0.15), size: 140)),
              Positioned(
                right: 30,
                top: 40,
                child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle),
                    child: Icon(icon, color: Colors.white, size: 40)),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 12)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(buttonText,
                              style: const TextStyle(
                                  color: AppColors.bannerStart,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12)),
                          const SizedBox(width: 4),
                          const Icon(Icons.play_arrow,
                              color: AppColors.bannerStart, size: 14),
                        ],
                      ),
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

  Widget _buildComingSoonCard() {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300, width: 2)),
      child: const Center(
          child: Text('Coming soon',
              style: TextStyle(
                  color: AppColors.bannerStart,
                  fontSize: 18,
                  fontWeight: FontWeight.bold))),
    );
  }
}

// ==========================================
// 5. LAYAR QIBLA COMPASS
// ==========================================
class QiblaScreen extends StatelessWidget {
  const QiblaScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Qibla Compas',
          style: TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF9D3988), Color(0xFF2C0F35)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              bottom: -10,
              left: -20,
              right: -20,
              child: Opacity(
                opacity: 0.15,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    Icon(Icons.mosque, size: 120, color: Colors.black),
                    Icon(Icons.mosque, size: 200, color: Colors.black),
                    Icon(Icons.mosque, size: 140, color: Colors.black),
                  ],
                ),
              ),
            ),
            Column(
              children: [
                SizedBox(
                    height: MediaQuery.of(context).padding.top +
                        kToolbarHeight +
                        20),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                              colors: [Colors.purple, Colors.pink]),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(Icons.view_in_ar,
                            color: Colors.black, size: 18),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Qibla Defined',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Container(
                  width: 320,
                  height: 320,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF3B1B4D),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 40,
                          offset: const Offset(0, 15)),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 320,
                        height: 320,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: SweepGradient(
                            startAngle: -pi / 2 - 0.4,
                            endAngle: -pi / 2 + 0.4,
                            colors: [
                              Colors.transparent,
                              Colors.purpleAccent.withOpacity(0.3),
                              Colors.transparent,
                            ],
                            stops: const [0.0, 0.5, 1.0],
                          ),
                        ),
                      ),
                      Positioned(top: 80, left: 80, child: _buildDot(4)),
                      Positioned(top: 100, right: 60, child: _buildDot(6)),
                      Positioned(bottom: 120, right: 90, child: _buildDot(3)),
                      Positioned(bottom: 100, left: 120, child: _buildDot(2)),
                      const Positioned(
                        top: 50,
                        child: Icon(Icons.view_in_ar,
                            color: Colors.purpleAccent, size: 45),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF5C3373),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.1), width: 3),
                        ),
                      ),
                      const Positioned(
                        bottom: 40,
                        left: 100,
                        child: Text(
                          'N',
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 28,
                            fontWeight: FontWeight.w300,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(flex: 2),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.4),
        shape: BoxShape.circle,
      ),
    );
  }
}

// ==========================================
// 6. LAYAR KALENDER
// ==========================================
class CalendarScreen extends StatelessWidget {
  const CalendarScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> days = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        backgroundColor: AppColors.appBackground,
        elevation: 0,
        centerTitle: true,
        title: const Text('Kalender',
            style: TextStyle(
                color: AppColors.textDark,
                fontSize: 20,
                fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 20,
                    offset: const Offset(0, 10))
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                        icon: const Icon(Icons.arrow_back_ios, size: 16),
                        onPressed: () {}),
                    Column(
                      children: const [
                        Text("May 2026",
                            style: TextStyle(
                                color: AppColors.textDark,
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),
                        Text("Dhu al-Qi'dah 1447",
                            style: TextStyle(
                                color: AppColors.textLight, fontSize: 12)),
                      ],
                    ),
                    IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, size: 16),
                        onPressed: () {}),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: days
                      .map((day) => Text(day,
                          style: const TextStyle(
                              color: AppColors.textLight,
                              fontWeight: FontWeight.w600)))
                      .toList(),
                ),
                const SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 35,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    int date = index - 3;
                    bool isCurrentMonth = date > 0 && date <= 31;
                    bool isToday = date == 1;

                    return Center(
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isToday
                              ? AppColors.bannerStart
                              : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            isCurrentMonth ? date.toString() : '',
                            style: TextStyle(
                              color: isToday
                                  ? Colors.white
                                  : (isCurrentMonth
                                      ? AppColors.textDark
                                      : Colors.transparent),
                              fontWeight:
                                  isToday ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text("Islamic Events",
              style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildEventCard('Puasa Ayyamul Bidh', '13, 14, 15 Dhu al-Qi\'dah',
              Icons.nights_stay_rounded),
          const SizedBox(height: 12),
          _buildEventCard(
              'Jumu\'ah Prayer', 'Every Friday', Icons.mosque_rounded),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildEventCard(String title, String date, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF2F4F6), width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: AppColors.bannerStart.withOpacity(0.1),
                shape: BoxShape.circle),
            child: Icon(icon, color: AppColors.bannerStart, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(date,
                    style: const TextStyle(
                        color: AppColors.textLight, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 7. LAYAR PROFIL
// ==========================================
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        backgroundColor: AppColors.appBackground,
        elevation: 0,
        centerTitle: true,
        title: const Text('Profil',
            style: TextStyle(
                color: AppColors.textDark,
                fontSize: 20,
                fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [AppColors.bannerStart, AppColors.bannerEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                      color: AppColors.bannerStart.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8))
                ]),
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: const Center(
                    child: Text('NA',
                        style: TextStyle(
                            color: AppColors.bannerStart,
                            fontSize: 28,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Nadya Reva Labibah',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Informatics Student, of class 4 ITA 2 at ITB Widya Gama Lumajang',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('Edit Profile',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w600)),
                )
              ],
            ),
          ),
          const SizedBox(height: 32),
          const Text("Settings",
              style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildProfileMenu(Icons.bookmark_border_rounded, 'My Bookmarks'),
          _buildProfileMenu(Icons.history_rounded, 'Reading History'),
          _buildProfileMenu(Icons.language_rounded, 'Language Preference'),
          _buildProfileMenu(Icons.notifications_none_rounded, 'Notifications'),
          _buildProfileMenu(Icons.help_outline_rounded, 'Help & Support'),
          const SizedBox(height: 24),
          _buildProfileMenu(Icons.logout_rounded, 'Log Out',
              isDestructive: true, onTap: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const SplashScreen()),
              (Route<dynamic> route) => false,
            );
          }),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildProfileMenu(IconData icon, String title,
      {bool isDestructive = false, VoidCallback? onTap}) {
    Color itemColor = isDestructive ? Colors.red.shade400 : AppColors.textDark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF2F4F6), width: 1.5),
        ),
        child: ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: isDestructive
                    ? Colors.red.shade50
                    : AppColors.appBackground,
                borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: itemColor, size: 22),
          ),
          title: Text(title,
              style: TextStyle(
                  color: itemColor, fontWeight: FontWeight.w600, fontSize: 15)),
          trailing: const Icon(Icons.arrow_forward_ios_rounded,
              color: AppColors.textLight, size: 16),
          onTap: onTap ?? () {},
        ),
      ),
    );
  }
}

// ==========================================
// 8. LAYAR DASHBOARD (JADWAL SHOLAT)
// ==========================================
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        children: [
          const Center(
            child: Column(
              children: [
                Text("12 Dhu al-Qi'dah 1444 H",
                    style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text("Friday, June 2, 2026",
                    style: TextStyle(color: AppColors.textLight, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            height: 140,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [AppColors.bannerStart, AppColors.bannerEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                      color: AppColors.bannerStart.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8))
                ]),
            child: Stack(
              children: [
                Positioned(
                  right: -10,
                  bottom: -10,
                  child: Icon(Icons.mosque,
                      color: Colors.black.withOpacity(0.1), size: 130),
                ),
                Positioned(
                  right: 30,
                  top: 20,
                  child: Icon(Icons.dark_mode,
                      color: Colors.black.withOpacity(0.2), size: 40),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text('Assalamu Alaikum',
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                      SizedBox(height: 8),
                      Text('15:45',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              height: 1.0)),
                      SizedBox(height: 4),
                      Text('2 hours left until Asr',
                          style:
                              TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 20,
                    offset: const Offset(0, 10))
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Today's Prayer Times",
                        style: TextStyle(
                            color: AppColors.textDark,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          color: const Color(0xFFFDE8F3),
                          borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.notifications,
                          color: AppColors.bannerStart, size: 20),
                    )
                  ],
                ),
                const SizedBox(height: 20),
                _buildPrayerRow("Fajr", "04:54 AM", Icons.wb_twilight,
                    isPast: true),
                const Divider(color: Color(0xFFF2F4F6), height: 24),
                _buildPrayerRow("Dhuhr", "12:11 PM", Icons.wb_sunny_rounded,
                    isPast: true),
                const Divider(color: Color(0xFFF2F4F6), height: 24),
                _buildPrayerRow("Asr", "03:15 PM", Icons.sunny, isActive: true),
                const Divider(color: Color(0xFFF2F4F6), height: 24),
                _buildPrayerRow(
                    "Maghrib", "06:19 PM", Icons.nights_stay_outlined),
                const Divider(color: Color(0xFFF2F4F6), height: 24),
                _buildPrayerRow("Isha", "07:25 PM", Icons.nights_stay),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text("Latest News",
              style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.bannerEnd,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                const Center(
                    child: Icon(Icons.image, color: Colors.white24, size: 50)),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle),
                    child:
                        const Icon(Icons.share, color: Colors.white, size: 16),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildPrayerRow(String name, String time, IconData icon,
      {bool isPast = false, bool isActive = false}) {
    Color textColor =
        isPast ? AppColors.textLight.withOpacity(0.5) : AppColors.textDark;
    FontWeight fontWeight = isActive ? FontWeight.bold : FontWeight.normal;

    return Row(
      children: [
        Icon(icon, color: textColor, size: 22),
        const SizedBox(width: 16),
        Text(name,
            style: TextStyle(
                color: textColor, fontSize: 16, fontWeight: fontWeight)),
        const Spacer(),
        Text(time,
            style: TextStyle(
                color: textColor, fontSize: 14, fontWeight: fontWeight)),
      ],
    );
  }
}

// ==========================================
// 9. LAYAR QURAN (TAB SURAH DLL)
// ==========================================
class QuranContentScreen extends StatefulWidget {
  const QuranContentScreen({Key? key}) : super(key: key);

  @override
  State<QuranContentScreen> createState() => _QuranContentScreenState();
}

class _QuranContentScreenState extends State<QuranContentScreen> {
  final List<Map<String, dynamic>> _paraList = [
    {
      'number': 1,
      'title': 'Juz 1',
      'subtitle': 'Starts at Page 1',
      'arabicText': 'الجزء ١'
    },
    {
      'number': 2,
      'title': 'Juz 2',
      'subtitle': 'Starts at Page 22',
      'arabicText': 'الجزء ٢'
    },
    {
      'number': 3,
      'title': 'Juz 3',
      'subtitle': 'Starts at Page 42',
      'arabicText': 'الجزء ٣'
    },
  ];

  void _showAddParaDialog() {
    final TextEditingController numberController = TextEditingController();
    final TextEditingController titleController = TextEditingController();
    final TextEditingController subtitleController = TextEditingController();
    final TextEditingController arabicController = TextEditingController();

    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Text('Tambah Juz',
                style: TextStyle(
                    color: AppColors.bannerStart, fontWeight: FontWeight.bold)),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                      controller: numberController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Nomor')),
                  TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: 'Judul')),
                  TextField(
                      controller: subtitleController,
                      decoration: const InputDecoration(labelText: 'Detail')),
                  TextField(
                      controller: arabicController,
                      decoration:
                          const InputDecoration(labelText: 'Teks Arab')),
                ],
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Batal')),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bannerStart),
                onPressed: () {
                  setState(() {
                    _paraList.add({
                      'number': int.tryParse(numberController.text) ??
                          (_paraList.length + 1),
                      'title': titleController.text.isNotEmpty
                          ? titleController.text
                          : 'Juz Baru',
                      'subtitle': subtitleController.text.isNotEmpty
                          ? subtitleController.text
                          : '-',
                      'arabicText': arabicController.text,
                    });
                  });
                  Navigator.pop(context);
                },
                child:
                    const Text('Simpan', style: TextStyle(color: Colors.white)),
              ),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text('Assalamualaikum',
                style: TextStyle(color: AppColors.textLight, fontSize: 18)),
            const SizedBox(height: 4),
            const Text('Nadya Reva',
                style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 24,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 24),
            Container(
              height: 130,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                      colors: [AppColors.bannerStart, AppColors.bannerEnd],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight),
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.bannerStart.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8))
                  ]),
              child: Stack(
                children: [
                  Positioned(
                      right: -20,
                      bottom: -20,
                      child: Transform.rotate(
                          angle: -0.2,
                          child: Icon(Icons.menu_book,
                              color: Colors.white.withOpacity(0.3),
                              size: 140))),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: const [
                          Icon(Icons.menu_book, color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text('Last Read',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500))
                        ]),
                        const Spacer(),
                        const Text('Al-Fatihah',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        const Text('Ayat No: 1',
                            style:
                                TextStyle(color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const TabBar(
              labelColor: AppColors.bannerStart,
              unselectedLabelColor: AppColors.textLight,
              indicatorColor: AppColors.bannerStart,
              indicatorWeight: 3,
              labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              tabs: [
                Tab(text: 'Surah'),
                Tab(text: 'Para'),
                Tab(text: 'Page'),
                Tab(text: 'Hijb')
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TabBarView(
                children: [
                  _buildSurahTab(),
                  _buildParaTab(),
                  _buildPageTab(),
                  _buildHijbTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSurahTab() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _buildListItem(1, 'Al-Fatihah', 'MECCAN • 7 VERSES',
            trailingText: 'الفاتحة', isSurah: true),
        const Divider(color: Color(0xFFE2E5EE)),
        _buildListItem(2, 'Al-Baqarah', 'MEDINIAN • 286 VERSES',
            trailingText: 'البقرة', isSurah: true),
        const Divider(color: Color(0xFFE2E5EE)),
        _buildListItem(3, 'Ali \'Imran', 'MECCAN • 200 VERSES',
            trailingText: 'آل عمران', isSurah: true),
        const Divider(color: Color(0xFFE2E5EE)),
        _buildListItem(4, 'An-Nisa', 'MECCAN • 176 VERSES',
            trailingText: 'النساء', isSurah: true),
      ],
    );
  }

  Widget _buildParaTab() {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView.separated(
        padding: const EdgeInsets.only(bottom: 80),
        itemCount: _paraList.length,
        separatorBuilder: (context, index) =>
            const Divider(color: Color(0xFFE2E5EE)),
        itemBuilder: (context, index) {
          final para = _paraList[index];
          return _buildListItem(para['number'], para['title'], para['subtitle'],
              trailingText: para['arabicText']);
        },
      ),
      floatingActionButton: FloatingActionButton.small(
        backgroundColor: AppColors.bannerStart,
        onPressed: _showAddParaDialog,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildPageTab() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: 10,
      itemBuilder: (context, index) => Column(children: [
        _buildListItem(index + 1, 'Page ${index + 1}', 'View Page Details',
            trailingText: ''),
        if (index < 9) const Divider(color: Color(0xFFE2E5EE)),
      ]),
    );
  }

  Widget _buildHijbTab() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: 10,
      itemBuilder: (context, index) => Column(children: [
        _buildListItem(index + 1, 'Hizb ${index + 1}', 'Quarter details',
            trailingText: 'الحزب ${index + 1}'),
        if (index < 9) const Divider(color: Color(0xFFE2E5EE)),
      ]),
    );
  }

  Widget _buildListItem(int number, String title, String subtitle,
      {String trailingText = '', bool isSurah = false}) {
    return Builder(builder: (context) {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        onTap: () {
          if (isSurah) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => DetailScreen(
                        surahName: title, arabicName: trailingText)));
          }
        },
        leading: SizedBox(
          width: 40,
          height: 40,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Transform.rotate(
                  angle: pi / 4,
                  child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                              color: AppColors.bannerStart, width: 1.5)))),
              Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                          color: AppColors.bannerStart, width: 1.5))),
              Text(number.toString(),
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                      fontSize: 13)),
            ],
          ),
        ),
        title: Text(title,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
                fontSize: 16)),
        subtitle: Text(subtitle,
            style: const TextStyle(color: AppColors.textLight, fontSize: 12)),
        trailing: trailingText.isNotEmpty
            ? Text(trailingText,
                style: const TextStyle(
                    color: AppColors.bannerStart,
                    fontSize: 20,
                    fontWeight: FontWeight.bold))
            : const SizedBox(),
      );
    });
  }
}

// ==========================================
// 10. DETAIL SCREEN (QURAN READER)
// ==========================================
class DetailScreen extends StatelessWidget {
  final String surahName;
  final String arabicName;

  const DetailScreen(
      {Key? key, required this.surahName, required this.arabicName})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textLight),
            onPressed: () => Navigator.pop(context)),
        title: Text(surahName,
            style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
              icon: const Icon(Icons.search, color: AppColors.textLight),
              onPressed: () {})
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                      colors: [AppColors.bannerStart, AppColors.bannerEnd],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight),
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.bannerStart.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10))
                  ]),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                      right: -30,
                      bottom: -30,
                      child: Icon(Icons.menu_book,
                          color: Colors.white.withOpacity(0.1), size: 180)),
                  Column(
                    children: [
                      Text(surahName,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w500)),
                      const SizedBox(height: 4),
                      const Text('The Opening',
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                      const SizedBox(height: 16),
                      Container(
                          width: 200,
                          height: 1,
                          color: Colors.white.withOpacity(0.3)),
                      const SizedBox(height: 16),
                      const Text('MECCAN • 7 VERSES',
                          style: TextStyle(
                              color: Colors.white,
                              letterSpacing: 1.2,
                              fontSize: 12)),
                      const SizedBox(height: 32),
                      const Text('بِسْمِ ٱللَّٰهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
                          style: TextStyle(color: Colors.white, fontSize: 28)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _buildAyahItem(1, 'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَـٰلَمِينَ',
                      '[All] praise is [due] to Allah, Lord of the worlds -'),
                  const Divider(
                      color: Color(0xFFE2E5EE), thickness: 1, height: 32),
                  _buildAyahItem(2, 'ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ',
                      'The Entirely Merciful, the Especially Merciful,'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAyahItem(int number, String arabicText, String englishText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
              color: const Color(0xFFF2F4F6),
              borderRadius: BorderRadius.circular(10)),
          child: Row(
            children: [
              Container(
                width: 27,
                height: 27,
                decoration: const BoxDecoration(
                    color: AppColors.bannerStart, shape: BoxShape.circle),
                child: Center(
                    child: Text(number.toString(),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold))),
              ),
              const Spacer(),
              const Icon(Icons.share_outlined,
                  color: AppColors.bannerStart, size: 22),
              const SizedBox(width: 20),
              const Icon(Icons.play_arrow_outlined,
                  color: AppColors.bannerStart, size: 26),
              const SizedBox(width: 20),
              const Icon(Icons.bookmark_border,
                  color: AppColors.bannerStart, size: 22),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(arabicText,
            textAlign: TextAlign.right,
            style: const TextStyle(
                fontSize: 24,
                color: AppColors.textDark,
                fontWeight: FontWeight.bold,
                height: 1.5)),
        const SizedBox(height: 16),
        Text(englishText,
            textAlign: TextAlign.left,
            style: const TextStyle(
                fontSize: 16, color: AppColors.textLight, height: 1.5)),
      ],
    );
  }
}
