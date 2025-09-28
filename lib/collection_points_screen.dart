import 'package:flutter/material.dart';

class CollectionPointsScreen extends StatelessWidget {
  // Seçilen şehir adını alacak parametre
  final String cityName;

  const CollectionPointsScreen({super.key, required this.cityName});

  // Örnek Toplama Noktaları Verisi (Bu veri gerçek uygulamada API'dan veya Firestore'dan gelecektir)
  List<Map<String, String>> getCollectionPoints(String city) {
    if (city == 'İstanbul') {
      return [
        {'name': 'Beşiktaş Belediyesi Geri Dönüşüm Tesisi', 'address': 'Cevizli Sk. No: 12, Beşiktaş', 'distance': '1.2 km'},
        {'name': 'İSKİ Atık Yağ Toplama Merkezi', 'address': 'Kartal Sanayi Bölgesi, Kartal', 'distance': '5.5 km'},
        {'name': 'Ataşehir Yağ Geri Kazanım Noktası', 'address': 'Atatürk Cad. No: 5, Ataşehir', 'distance': '2.1 km'},
      ];
    } else if (city == 'Ankara') {
      return [
        {'name': 'Çankaya Belediyesi Çevre Birimi', 'address': 'Tunalı Hilmi Cad. No: 88, Çankaya', 'distance': '0.9 km'},
        {'name': 'Ankara Ticaret Odası Tesisi', 'address': 'Eskişehir Yolu 5. Km, Söğütözü', 'distance': '3.4 km'},
      ];
    } else if (city == 'İzmir') {
      return [
        {'name': 'Konak Geri Kazanım Noktası', 'address': 'Alsancak Liman Girişi', 'distance': '4.0 km'},
        {'name': 'Bornova Çevre Tesisi', 'address': 'Ege Üniversitesi Yanı', 'distance': '1.5 km'},
      ];
    }
    else if (city == 'Bursa') {
      return [
        {'name': 'Nilüfer Belediyesi Noktası', 'address': 'Nilüfer Organize Sanayi', 'distance': '2.0 km'},
      ];
    }
    else {
      // Diğer şehirler için varsayılan
      return [
        {'name': 'Merkez Geri Dönüşüm Tesisi', 'address': 'Büyük Sanayi Sitesi, Merkez', 'distance': '1.8 km'},
        {'name': 'Çevre Dostu Yağ İstasyonu', 'address': 'Ana Cadde Üzeri, 5. Blok', 'distance': '0.5 km'},
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    // Şehir adı boş gelirse diye kontrol ekliyoruz
    final city = cityName.isEmpty ? 'Bilinmeyen Şehir' : cityName;
    final points = getCollectionPoints(city);

    // Tema renklerini alalım (Geri dönüş renkleriyle birlikte, tema hatası riskini azaltır)
    final colorScheme = Theme.of(context).colorScheme;
    final primaryColor = colorScheme.primary;
    final onPrimaryColor = colorScheme.onPrimary;
    final secondaryColor = colorScheme.secondary;

    return Scaffold(
      appBar: AppBar(
        title: Text('$city Toplama Noktaları'),
        centerTitle: true,
        backgroundColor: primaryColor,
        foregroundColor: onPrimaryColor,
        elevation: 1,
      ),
      body: Column(
        children: [
          // Harita Simülasyon Alanı
          Container(
            height: 180,
            width: double.infinity,
            color: Colors.grey.shade100,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map, size: 50, color: secondaryColor.withOpacity(0.7)),
                  const SizedBox(height: 5),
                  Text(
                    'Harita Görünümü Simülasyonu',
                    style: TextStyle(color: secondaryColor.withOpacity(0.8), fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
          ),

          // Liste Başlığı ve Sırala Butonu
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${points.length} Adet Nokta Bulundu',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Noktalar mesafeye göre sıralandı.')),
                    );
                  },
                  icon: const Icon(Icons.sort),
                  label: const Text('Sırala'),
                ),
              ],
            ),
          ),

          // Toplama Noktaları Listesi
          Expanded(
            child: ListView.builder(
              itemCount: points.length,
              itemBuilder: (context, index) {
                final point = points[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: secondaryColor.withOpacity(0.1),
                      child: Icon(Icons.location_pin, color: secondaryColor),
                    ),
                    title: Text(
                      point['name']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(point['address']!),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          point['distance']!,
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green.shade700),
                        ),
                        IconButton(
                          icon: const Icon(Icons.navigation, color: Colors.blueAccent, size: 20),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${point['name']} için navigasyon başlatılıyor...')),
                            );
                          },
                        ),
                      ],
                    ),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${point['name']} detayları yükleniyor...')),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
