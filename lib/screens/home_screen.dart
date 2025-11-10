import 'package:flutter/material.dart';
import '../widgets/atm_card.dart';
import '../widgets/transaction_item.dart';
import '../models/transaction.dart';
import '../widgets/grid_menu_item.dart'; // Asumsikan ini adalah versi Blue/Modern

// --- TEMA DAN WARNA BIRU BARU (Disederhanakan untuk tampilan bersih) ---
const Color _kPrimaryBlue = Color(0xFF007BFF); // Biru terang yang cerah
const Color _kSecondaryBlue = Color(0xFF005691); // Biru gelap (untuk Kartu)
const Color _kBackgroundColor = Color(
  0xFFF0F4F8,
); // Background abu-abu kebiruan sangat terang
const Color _kTextColorDark = Color(0xFF2C3E50); // Teks gelap
const Color _kCardBackground =
    Colors.white; // Background putih untuk elemen utama

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // --- WIDGET HELPER BARU: Judul dengan Aksen Kotak Biru ---
  Widget _buildSectionTitle(String title, {bool isAppTitle = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isAppTitle ? 24 : 20,
            fontWeight: FontWeight.w700,
            color: _kTextColorDark,
          ),
        ),
        const SizedBox(height: 4),
        // Aksen Kotak Biru (Underline)
        Container(
          height: isAppTitle ? 4 : 3, // Tebal
          width: isAppTitle ? 50 : 40, // Panjang
          decoration: BoxDecoration(
            color: _kPrimaryBlue,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
      ],
    );
  }

  // Fungsi untuk membangun Floating Navbar Item
  Widget _buildNavItem({
    required IconData icon,
    required bool isSelected,
    required String label,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: isSelected ? _kPrimaryBlue : _kTextColorDark.withOpacity(0.6),
          size: 26,
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected
                ? _kPrimaryBlue
                : _kTextColorDark.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Asumsi indeks 0 (Home) adalah yang aktif
    const int currentIndex = 0;

    final transactions = [
      TransactionModel('Coffee Shop', '-Rp35.000', 'Food'),
      TransactionModel('Grab Ride', '-Rp25.000', 'Travel'),
      TransactionModel('Gym Membership', '-Rp150.000', 'Health'),
      TransactionModel('Movie Ticket', '-Rp60.000', 'Event'),
      TransactionModel('Salary', '+Rp5.000.000', 'Income'),
    ];

    return Scaffold(
      backgroundColor: _kBackgroundColor,

      // #################################################
      // ## BOTTOM NAVIGATION BAR (Tidak ada perubahan)
      // #################################################
      bottomNavigationBar: Container(
        height: 75,
        margin: const EdgeInsets.only(bottom: 25, left: 20, right: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: _kPrimaryBlue.withOpacity(0.2),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Home
              IconButton(
                onPressed: () {},
                icon: _buildNavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  isSelected: currentIndex == 0,
                ),
              ),
              // Budget
              IconButton(
                onPressed: () {},
                icon: _buildNavItem(
                  icon: Icons.pie_chart_rounded,
                  label: 'Budget',
                  isSelected: currentIndex == 1,
                ),
              ),
              // Plus/Add (Floating Action Button style)
              IconButton(
                onPressed: () {},
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: _kPrimaryBlue,
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
              // Cards
              IconButton(
                onPressed: () {},
                icon: _buildNavItem(
                  icon: Icons.credit_card_rounded,
                  label: 'Cards',
                  isSelected: currentIndex == 3,
                ),
              ),
              // Profile
              IconButton(
                onPressed: () {},
                icon: _buildNavItem(
                  icon: Icons.person_rounded,
                  label: 'Profile',
                  isSelected: currentIndex == 4,
                ),
              ),
            ],
          ),
        ),
      ),

      body: CustomScrollView(
        slivers: [
          // ## SLIVER APP BAR DENGAN JUDUL BERAKSEN
          SliverAppBar(
            backgroundColor: _kBackgroundColor,
            elevation: 0,
            floating: true,
            pinned: false,
            centerTitle: false,
            title: _buildSectionTitle(
              'Finance Mate',
              isAppTitle: true, // Gunakan gaya judul aplikasi yang lebih besar
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: CircleAvatar(
                  backgroundColor: _kPrimaryBlue.withOpacity(0.15),
                  child: const Icon(
                    Icons.notifications_none,
                    color: _kPrimaryBlue,
                  ),
                ),
              ),
            ],
          ),

          // ## ISI UTAMA DALAM SLIVER LIST
          SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: 10),

              // --- My Cards Title dengan Aksen ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: _buildSectionTitle('My Cards'),
              ),
              const SizedBox(height: 16),

              // --- Banner Cards ---
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: const [
                    AtmCard(
                      bankName: 'Bank A',
                      cardNumber: '**** 2345',
                      balance: 'Rp12.500.000',
                      color1: _kSecondaryBlue,
                      color2: _kPrimaryBlue,
                    ),
                    SizedBox(width: 16),
                    AtmCard(
                      bankName: 'Bank B',
                      cardNumber: '**** 8765',
                      balance: 'Rp5.350.000',
                      color1: Color(0xFF00C6FF),
                      color2: Color(0xFF0072FF),
                    ),
                    SizedBox(width: 4),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // --- Quick Access Menu Title dengan Aksen ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: _buildSectionTitle('Quick Access'),
              ),
              const SizedBox(height: 16),

              // --- Grid Menu 4 Kolom ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    GridMenuItem(icon: Icons.send_rounded, label: 'Transfer'),
                    GridMenuItem(
                      icon: Icons.qr_code_scanner_rounded,
                      label: 'Scan Pay',
                    ),
                    GridMenuItem(
                      icon: Icons.insights_rounded,
                      label: 'Insight',
                    ),
                    GridMenuItem(
                      icon: Icons.account_balance_wallet_rounded,
                      label: 'Top Up',
                    ),
                    GridMenuItem(icon: Icons.history_rounded, label: 'History'),
                    GridMenuItem(
                      icon: Icons.receipt_long_rounded,
                      label: 'Bills',
                    ),
                    GridMenuItem(
                      icon: Icons.security_rounded,
                      label: 'Security',
                    ),
                    GridMenuItem(
                      icon: Icons.settings_rounded,
                      label: 'Settings',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // --- Transaction List Header dengan Aksen ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment
                      .start, // Penting agar aksen sejajar dengan Row
                  children: [
                    _buildSectionTitle('Recent Transactions'),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'View All',
                        style: TextStyle(
                          color: _kPrimaryBlue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // --- Transaction List dalam Kartu Putih ---
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20.0),
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: _kCardBackground,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: _kTextColorDark.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == transactions.length - 1 ? 0 : 10.0,
                      ),
                      child: TransactionItem(transaction: transactions[index]),
                    );
                  },
                ),
              ),
              const SizedBox(height: 120),
            ]),
          ),
        ],
      ),
    );
  }
}
