import 'package:flutter/material.dart';

class GrayWaterScreen extends StatefulWidget {
  const GrayWaterScreen({super.key});

  @override
  State<GrayWaterScreen> createState() => _GrayWaterScreenState();
}

class _GrayWaterScreenState extends State<GrayWaterScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // --- Örnek Gri Su Verileri ---
  double _potentialSavingLiters = 1500; // Aylık Potansiyel Tasarruf
  double _lastWeekCollectedLiters = 150; // Geçen hafta yeniden kullanılan miktar
  int _showersPerWeek = 5;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gri Su Yönetimi'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 1,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: colorScheme.secondary,
          labelColor: colorScheme.onPrimary,
          unselectedLabelColor: colorScheme.onPrimary.withOpacity(0.7),
          tabs: const [
            Tab(text: 'Eğitim', icon: Icon(Icons.school)),
            Tab(text: 'Takip', icon: Icon(Icons.data_usage)),
            Tab(text: 'Hesapla', icon: Icon(Icons.calculate)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 1. Eğitim Sekmesi
          _buildEducationTab(colorScheme),

          // 2. Takip Sekmesi
          _buildTrackingTab(colorScheme),

          // 3. Hesaplama Sekmesi
          _buildCalculatorTab(colorScheme),
        ],
      ),
    );
  }

  // --- Tab 1: Eğitim ---
  Widget _buildEducationTab(ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoCard(
            title: 'Gri Su Nedir?',
            content: 'Tuvalet hariç lavabo, duş ve çamaşır makinelerinden gelen atık sudur. Basit filtrelemeyle yeniden kullanılabilir.',
            icon: Icons.waves,
            color: colorScheme.primary,
          ),
          _buildInfoCard(
            title: 'Kullanım Alanları',
            content: 'Bahçe/peyzaj sulaması, tuvalet sifonu ve dış mekan temizliği için uygundur.',
            icon: Icons.check_circle_outline,
            color: Colors.green,
          ),
          _buildInfoCard(
            title: 'ASLA Kullanmayın',
            content: 'İçme, yemek hazırlama, banyo yapma ve sebze sulamada kullanılmamalıdır.',
            icon: Icons.warning_amber,
            color: Colors.redAccent,
          ),
        ],
      ),
    );
  }

  // --- Tab 2: Takip ---
  Widget _buildTrackingTab(ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Aylık Potansiyel Tasarruf: ${_potentialSavingLiters.toStringAsFixed(0)} Litre',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _buildMetricCard(
            title: 'Geçen Hafta Yeniden Kullanım',
            value: '${_lastWeekCollectedLiters.toStringAsFixed(0)} L',
            icon: Icons.restore_from_trash,
            color: colorScheme.secondary,
          ),
          const SizedBox(height: 20),
          Text(
            'Gri Su Toplama Kaydı',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colorScheme.primary),
          ),
          const Divider(),
          // Örnek Kayıt Listesi
          _buildCollectionRecord(date: 'Dün', amount: 35, colorScheme: colorScheme),
          _buildCollectionRecord(date: '2 Gün Önce', amount: 20, colorScheme: colorScheme),

          const SizedBox(height: 20),
          Center(
            child: ElevatedButton.icon(
              onPressed: () {
                // Yeni kayıt ekleme modalı
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Yeni toplama kaydı eklenecek.')),
                );
              },
              icon: const Icon(Icons.add_task),
              label: const Text('Yeniden Kullanım Kaydet'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
          )
        ],
      ),
    );
  }

  // --- Tab 3: Hesaplama ---
  Widget _buildCalculatorTab(ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gri Su Üretim Tahmini',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: colorScheme.primary),
          ),
          const SizedBox(height: 15),

          Text('Haftalık duş sayısı: ${_showersPerWeek}'),
          Slider(
            value: _showersPerWeek.toDouble(),
            min: 1,
            max: 14,
            divisions: 13,
            label: _showersPerWeek.toString(),
            onChanged: (double value) {
              setState(() {
                _showersPerWeek = value.round();
              });
            },
          ),

          Text(
            'Tahmini Haftalık Gri Su Potansiyeli:',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          Text(
            '${(_showersPerWeek * 50).toStringAsFixed(0)} Litre', // Varsayım: Her duş 50 litre
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: colorScheme.secondary),
          ),

          const SizedBox(height: 20),
          _buildInfoCard(
            title: 'Not:',
            content: 'Bu tahminler ortalama değerlere dayanır. Düşük akışlı duş başlıkları potansiyeli düşürecektir.',
            icon: Icons.info_outline,
            color: Colors.blueGrey,
          ),
        ],
      ),
    );
  }

  // --- Yardımcı Widget'lar ---
  Widget _buildInfoCard({required String title, required String content, required IconData icon, required Color color}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon, color: color, size: 30),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(content),
      ),
    );
  }

  Widget _buildMetricCard({required String title, required String value, required IconData icon, required Color color}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
                Text(value, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: color)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollectionRecord({required String date, required double amount, required ColorScheme colorScheme}) {
    return ListTile(
      leading: Icon(Icons.local_drink_outlined, color: colorScheme.secondary),
      title: Text('$date'),
      trailing: Text(
        '${amount.toStringAsFixed(0)} Litre',
        style: TextStyle(fontWeight: FontWeight.bold, color: colorScheme.secondary),
      ),
    );
  }
}