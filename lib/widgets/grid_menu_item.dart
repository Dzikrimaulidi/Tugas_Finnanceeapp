import 'package:flutter/material.dart';

// --- WARNA TEMA BARU ---
const Color _kPrimaryBlue = Color(0xFF007BFF); // Warna Biru Aksen
const Color _kTextColorDark = Color(0xFF2C3E50); // Teks Gelap Utama
const Color _kGridBackground =
    Colors.white; // Background Putih untuk elemen dalam Grid
const Color _kIconBackground = Color(
  0xFFE8F0FE,
); // Biru Sangat Pucat untuk background icon

class GridMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap; // Tambahkan onTap agar item bisa diklik

  const GridMenuItem({
    super.key,
    required this.icon,
    required this.label,
    this.onTap, // Opsional
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // Menambahkan fungsi klik
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(
          color: _kGridBackground, // Background putih bersih
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            // Bayangan halus untuk efek melayang
            BoxShadow(
              color: _kTextColorDark.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ikon dengan Background Lingkaran Biru Pucat
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _kIconBackground, // Biru sangat pucat
                borderRadius: BorderRadius.circular(10), // Sudut lebih membulat
              ),
              child: Icon(
                icon,
                size: 24, // Ukuran ikon lebih kecil, lebih proporsional
                color: _kPrimaryBlue, // Warna biru utama
              ),
            ),
            const SizedBox(height: 6),

            // Label
            Flexible(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12, // Font lebih kecil agar muat di grid 4 kolom
                  color: _kTextColorDark,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
