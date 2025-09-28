import 'package:flutter/material.dart';

// İpuçlarını tutan model (Basit bir Map yapısı)
class Tip {
  final String title;
  final String description;
  final String category;
  final IconData icon;

  const Tip({
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
  });
}

// Tüm İpuçları Listesi (Statik Veri)
const List<Tip> allTips = [
  // Banyo İpuçları
  Tip(
    title: "Kısa Duş Challenge",
    description: "Duş sürenizi 5 dakikayla sınırlandırarak haftada yüzlerce litre su tasarrufu yapın.",
    category: "Banyo",
    icon: Icons.timer,
  ),
  Tip(
    title: "Diş Fırçalarken Kapat",
    description: "Dişlerinizi fırçalarken musluğu kapatmak, dakikada 6 litre su tasarrufu sağlar.",
    category: "Banyo",
    icon: Icons.water_drop_outlined,
  ),
  Tip(
    title: "Az Akışlı Başlık",
    description: "Düşük akışlı duş başlığı takarak su kullanımınızı %25-50 oranında azaltabilirsiniz.",
    category: "Banyo",
    icon: Icons.shower,
  ),

  // Mutfak İpuçları
  Tip(
    title: "Tam Dolu Makine",
    description: "Bulaşık ve çamaşır makinelerini tam doldurmadan çalıştırmayın.",
    category: "Mutfak",
    icon: Icons.local_laundry_service,
  ),
  Tip(
    title: "Suyu Tekrar Kullan",
    description: "Sebze yıkadığınız suyu saksı bitkilerinizi veya bahçenizi sulamak için kullanın.",
    category: "Mutfak",
    icon: Icons.recycling,
  ),
  Tip(
    title: "Dondurucuda Çözdürme",
    description: "Donmuş gıdaları sıcak suda değil, buzdolabında çözdürün.",
    category: "Mutfak",
    icon: Icons.kitchen,
  ),

  // Genel ve Teknik İpuçları
  Tip(
    title: "Sızıntıları Onar",
    description: "Damlayan bir musluk ayda 1000 litreden fazla su harcayabilir. Sızıntıları hemen onarın.",
    category: "Genel",
    icon: Icons.plumbing,
  ),
  Tip(
    title: "Klozet Tasarrufu",
    description: "Klozet rezervuarına plastik şişe koyarak her sifonda daha az su harcayın.",
    category: "Genel",
    icon: Icons.wc,
  ),
  Tip(
    title: "Yağmur Suyu Topla",
    description: "Bahçe sulaması için mümkünse yağmur suyu toplama sistemleri kullanın.",
    category: "Bahçe",
    icon: Icons.cloudy_snowing,
  ),
];

class TipsScreen extends StatefulWidget {
  const TipsScreen({super.key});

  @override
  State<TipsScreen> createState() => _TipsScreenState();
}

class _TipsScreenState extends State<TipsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _categories = ["Tümü", "Banyo", "Mutfak", "Genel", "Bahçe"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Kategorilenmiş ipuçlarını döndüren fonksiyon
  List<Tip> _getTipsByCategory(String category) {
    if (category == "Tümü") {
      return allTips;
    }
    return allTips.where((tip) => tip.category == category).toList();
  }

  // Tek bir ipucu öğesini oluşturan widget
  Widget _buildTipItem(BuildContext context, Tip tip) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colorScheme.secondary.withOpacity(0.15),
          child: Icon(tip.icon, color: colorScheme.secondary, size: 24),
        ),
        title: Text(
          tip.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          tip.description,
          style: TextStyle(color: colorScheme.onSurfaceVariant),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: colorScheme.onSurfaceVariant),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Kategori: ${tip.category} İpucu: ${tip.title}')),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasarruf İpuçları'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
        // Kategorileri TabBar ile gösteriyoruz
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: colorScheme.onPrimary,
          unselectedLabelColor: colorScheme.onPrimary.withOpacity(0.7),
          indicatorColor: colorScheme.onPrimary,
          tabs: _categories.map((cat) => Tab(text: cat)).toList(),
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: _categories.map((category) {
          // Her kategori için ayrı bir liste oluşturuyoruz
          final tips = _getTipsByCategory(category);

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            itemCount: tips.length,
            itemBuilder: (context, index) {
              return _buildTipItem(context, tips[index]);
            },
          );
        }).toList(),
      ),
    );
  }
}
