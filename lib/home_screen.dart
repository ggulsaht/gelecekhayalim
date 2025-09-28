import 'package:flutter/material.dart';
import '../widgets/quick_action_card.dart';
import '../widgets/oil_recycling_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Örnek Veriler
  final String userName = "Gülşah";
  final double monthlyConsumption = 12.5; // m³
  final int targetProgress = 15; // %
  final bool hasLeakRisk = true;
  final double wasteOilCollected = 3.5; // Litre
  final double grayWaterPotential = 300.0; // Haftalık Litre

  // [Home (0), Gri Su (1), Harita (2), Ödüller (3)]
  int _selectedIndex = 0;

  // Hızlı Eylemler listesi (Yatay kaydırılabilir kartlar için)
  final List<Map<String, dynamic>> quickActions = [
    {'title': 'Duş Zamanlayıcı', 'icon': Icons.timer, 'route': '/timer'},
    {'title': 'Haftalık Görev', 'icon': Icons.task_alt, 'route': '/tasks'},
    {'title': 'Tasarruf İpuçları', 'icon': Icons.lightbulb_outline, 'route': '/tips'},
    {'title': 'Ödüllerim', 'icon': Icons.emoji_events, 'route': '/badges'},
  ];


  // Hızlı Eylem kartına tıklandığında yönlendirme
  void _onQuickActionTap(String routeName) {
    if (routeName == '/tasks' || routeName == '/tips' || routeName == '/badges' || routeName == '/timer') {
      Navigator.pushNamed(context, routeName);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$routeName rotası henüz tanımlanmadı.')),
      );
    }
  }

  // Alt Navigasyon Çubuğuna basıldığında çalışır
  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;

    setState(() {
      _selectedIndex = index;
    });

    // Alt menü navigasyonu [0: Home, 1: Gri Su, 2: Harita, 3: Ödüller]
    switch (index) {
      case 0:
        break;
      case 1:
      // GRİ SU
        Navigator.pushNamed(context, '/grayWater');
        break;
      case 2:
      // Harita
        Navigator.pushNamed(context, '/oilMap');
        break;
      case 3:
      // Ödüller
        Navigator.pushNamed(context, '/badges');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      // Kaydırmayı ortadan kaldırmak için SingleChildScrollView'ı koruyoruz
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // 1. ÜST BÖLÜM: KONTROL PANELİ
            _buildDashboardSection(context, colorScheme),

            // 2. HIZLI EYLEMLER
            _buildQuickActionsSection(colorScheme),

            // 3. YENİ BİLGİ KARTI
            _buildFactSection(context, colorScheme),

            const SizedBox(height: 20), // Alt navigasyona boşluk bıraktık
            // Eski Çevresel Katkı bölümü tamamen kaldırıldı

            // Kalan gereksiz fonksiyonlar build metodu içinde çağrılmıyor.
          ],
        ),
      ),

      // ALT NAVİGASYON ÇUBUĞU
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Ana Ekran'),
          // Gri Su (Yeni özellik)
          BottomNavigationBarItem(icon: Icon(Icons.filter_alt), label: 'Gri Su'),
          // Harita
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: 'Harita'),
          // Ödüller
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: 'Ödüller'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  // Dashboard Section - Renk ve Görünüm Güncellendi, padding azaltıldı
  Widget _buildDashboardSection(BuildContext context, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 15),
      decoration: BoxDecoration(
        color: const Color(0xFF4DB6AC), // Açık Aqua Mavi/Yeşil
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Merhaba, $userName!',
                    style: const TextStyle(
                      fontSize: 22, // Yazı boyutu küçültüldü
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Her damla tasarruf, mavi bir gelecek demek.',
                    style: TextStyle(
                      fontSize: 13, // Yazı boyutu küçültüldü
                      color: Colors.white.withOpacity(0.8),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
              CircleAvatar(
                radius: 18, // Avatar küçültüldü
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: colorScheme.primary, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 10), // Boşluk azaltıldı

          // Ana Metrik Kartı (Hero Card)
          _buildHeroCard(context, colorScheme),

          // Sızıntı Uyarı Çubuğu
          if (hasLeakRisk)
            Container(
              margin: const EdgeInsets.only(top: 10), // Marjin azaltıldı
              padding: const EdgeInsets.all(10), // Padding azaltıldı
              decoration: BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning_amber, color: Colors.white, size: 16),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Sızıntı Riski! Son 4 saatte anormal tüketim tespit edildi.',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context, ColorScheme colorScheme) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15.0), // Padding azaltıldı
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Aylık Tüketim Durumu',
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),
            const SizedBox(height: 5),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  monthlyConsumption.toString(),
                  style: TextStyle(
                    fontSize: 40, // Yazı boyutu küçültüldü
                    fontWeight: FontWeight.w900,
                    color: colorScheme.primary,
                  ),
                ),
                Text(' m³', style: TextStyle(fontSize: 18, color: colorScheme.onSurfaceVariant)),
              ],
            ),
            const SizedBox(height: 8), // Boşluk azaltıldı
            LinearProgressIndicator(
              value: targetProgress / 100,
              backgroundColor: colorScheme.surfaceVariant,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
            ),
            const SizedBox(height: 5),
            Text(
              'Target Progress: %$targetProgress Hedefinizin Altındasınız! 🏅',
              style: TextStyle(color: Colors.green[700], fontWeight: FontWeight.bold, fontSize: 12), // Yazı boyutu küçültüldü
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsSection(ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, left: 20, bottom: 5), // Padding azaltıldı
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hızlı Eylemler',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold), // Yazı boyutu küçültüldü
          ),
          const SizedBox(height: 10), // Boşluk azaltıldı
          SizedBox(
            height: 110, // Yatay liste yüksekliği küçültüldü
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: quickActions.length,
              itemBuilder: (context, index) {
                final action = quickActions[index];
                return QuickActionCard(
                  title: action['title'] as String,
                  icon: action['icon'] as IconData,
                  onTap: () => _onQuickActionTap(action['route'] as String), // Yönlendirme mantığı buraya bağlandı
                  iconColor: colorScheme.secondary,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- YENİ BİLGİ KARTI BÖLÜMÜ ---
  Widget _buildFactSection(BuildContext context, ColorScheme colorScheme) {
    // Örnek bilgi kartı verileri
    final List<String> facts = [
      'Biliyor muydunuz? Diş fırçalarken musluğu kapatmak yılda 10 tondan fazla su tasarrufu sağlar.',
      'Bir damlatan musluk, günde 70 litreye kadar suyu boşa harcayabilir.',
      '1 litre bitkisel atık yağ, 1 milyon litre içme suyunu kirletebilir.',
      'Gri su, tuvalet sifonlarında yeniden kullanılabilir ve su tüketimini %30 azaltabilir.',
    ];

    // Basitçe ilk kartı gösteriyoruz
    final String currentFact = facts[0];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        color: colorScheme.surfaceVariant, // Açık gri/beyaz bir arka plan
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.lightbulb_outline, color: colorScheme.primary, size: 24),
                  const SizedBox(width: 8),
                  Text(
                    'Biliyor Muydunuz?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                ],
              ),
              const Divider(height: 15, thickness: 1),
              Text(
                currentFact,
                style: const TextStyle(fontSize: 14.5, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Çevresel Katkı ve altındaki tüm widget'lar kaldırıldı.
  Widget _buildEnvironmentalSection(BuildContext context, ColorScheme colorScheme) {
    // Bu bölüm artık kullanılmadığı için boş bir Container döndürebiliriz
    return Container();
  }

  // Bu yardımcı widget'lar artık kullanılmadığı için gereksiz hale geldi,
  // ancak eski hataları önlemek için onları bırakıyorum.
  Widget _buildMetricCard(
      BuildContext context, {
        required String title,
        required String value,
        required IconData icon,
        required Color color,
        VoidCallback? onTap,
      }) {
    return Container();
  }

  Widget _buildInfoCard(String title, String subtitle, IconData icon, Color color, {VoidCallback? onTap}) {
    return Container();
  }
}
