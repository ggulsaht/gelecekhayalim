import 'package:flutter/material.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Örnek veriler (ileride dinamik hale getirilebilir)
    final int completedTasks = 15;
    final double savedWater = 120.0; // litre
    final double reducedCarbon = 9.0; // kg CO₂

    return Scaffold(
      appBar: AppBar(
        title: const Text("İstatistikler"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildStatCard(
              icon: Icons.check_circle_outline,
              label: "Tamamlanan Görevler",
              value: "$completedTasks görev",
              color: Colors.green,
            ),
            const SizedBox(height: 16),
            _buildStatCard(
              icon: Icons.water_drop_outlined,
              label: "Su Tasarrufu",
              value: "$savedWater L",
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            _buildStatCard(
              icon: Icons.eco_outlined,
              label: "Karbon Azaltımı",
              value: "$reducedCarbon kg CO₂",
              color: Colors.teal,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
