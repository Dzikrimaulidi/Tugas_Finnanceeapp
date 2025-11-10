import 'package:flutter/material.dart';
import '../models/transaction.dart';

// --- WARNA TEMA BARU ---
const Color _kPrimaryBlue = Color(0xFF007BFF); // Warna Biru Aksen
const Color _kTextColorDark = Color(0xFF2C3E50); // Teks Gelap Utama
const Color _kExpenseColor = Color(0xFFE74C3C); // Merah untuk Pengeluaran
const Color _kIncomeColor = Color(0xFF2ECC71); // Hijau untuk Pendapatan
const Color _kIconBackground = Color(
  0xFFE8F0FE,
); // Biru Sangat Pucat untuk background icon

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionItem({super.key, required this.transaction});

  // Helper untuk mendapatkan ikon berdasarkan kategori
  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Food':
        return Icons.local_dining_rounded;
      case 'Travel':
        return Icons.flight_takeoff_rounded;
      case 'Health':
        return Icons.healing_rounded;
      case 'Event':
        return Icons.movie_rounded;
      case 'Income':
        return Icons.savings_rounded;
      default:
        return Icons.monetization_on_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isExpense = transaction.amount.startsWith('-');
    final Color amountColor = isExpense ? _kExpenseColor : _kIncomeColor;
    final IconData categoryIcon = _getIconForCategory(transaction.category);

    return Container(
      // Tidak menggunakan Card agar menyatu dengan Card pembungkus di HomeScreen
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors
            .transparent, // Transparan agar mengikuti Container induk (putih)
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          // 1. Ikon Kategori dengan Background Circle
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _kIconBackground, // Background biru pucat
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(categoryIcon, color: _kPrimaryBlue, size: 24),
          ),
          const SizedBox(width: 15),

          // 2. Judul dan Kategori
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _kTextColorDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  transaction.category,
                  style: TextStyle(
                    fontSize: 14,
                    color: _kTextColorDark.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),

          // 3. Jumlah Transaksi
          Text(
            transaction.amount,
            style: TextStyle(
              color: amountColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
