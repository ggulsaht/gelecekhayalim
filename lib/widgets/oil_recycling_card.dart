import 'package:flutter/material.dart';

class OilRecyclingCard extends StatelessWidget {
  final double wasteOilCollected;
  final VoidCallback onMapTap;
  final ColorScheme colorScheme;

  const OilRecyclingCard({
    super.key,
    required this.wasteOilCollected,
    required this.onMapTap,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // Kartın rengi temayı yansıtacak şekilde ayarlandı
      color: Colors.lightGreen.shade50,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
                'Atık Yağ Puanı',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$wasteOilCollected Litre',
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Colors.green),
                ),
                ElevatedButton.icon(
                  onPressed: onMapTap, // Harita navigasyonunu tetikler
                  icon: const Icon(Icons.location_on),
                  label: const Text('Toplama Noktasını Bul'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, // Çevresel vurgu için yeşil kullanıldı
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ],
            ),
            const Divider(height: 25),
            Text(
              '💧 $wasteOilCollected Milyon litre suyu kirlenmekten korudunuz!',
              style: TextStyle(fontSize: 14, color: Colors.green.shade800),
            ),
          ],
        ),
      ),
    );
  }
}
