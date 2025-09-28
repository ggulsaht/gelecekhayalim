import 'package:flutter/material.dart';
import 'collection_points_screen.dart'; // CollectionPointsScreen'i import ediyoruz

class WasteOilScreen extends StatefulWidget {
  const WasteOilScreen({super.key});

  @override
  State<WasteOilScreen> createState() => _WasteOilScreenState();
}

class _WasteOilScreenState extends State<WasteOilScreen> {
  final List<String> _cities = [
    'İstanbul',
    'Ankara',
    'İzmir',
    'Antalya',
    'Bursa',
    'Adana',
    'Konya',
    'Kayseri',
  ];

  String _searchQuery = '';
  late List<String> _filteredCities;

  @override
  void initState() {
    super.initState();
    _filteredCities = _cities;
  }

  void _filterCities(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredCities = _cities;
      } else {
        _filteredCities = _cities
            .where((city) => city.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  // Şehir kartına tıklandığında CollectionPointsScreen'e yönlendirme yapar
  void _navigateToCollectionPoints(String cityName) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) =>CollectionPointsScreen(cityName: cityName),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atık Yağ Toplama Bölgeleri'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        elevation: 1,
      ),
      body: Column(
        children: [
          // Arama Çubuğu
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: _filterCities,
              decoration: InputDecoration(
                labelText: 'Şehir Ara...',
                hintText: 'İstanbul, Ankara...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _filterCities(''); // Arama metnini temizler
                  },
                )
                    : null,
              ),
            ),
          ),

          // Şehir Listesi
          Expanded(
            child: ListView.builder(
              itemCount: _filteredCities.length,
              itemBuilder: (context, index) {
                final city = _filteredCities[index];
                final cityInitial = city.substring(0, 1);

                return Card(
                  elevation: 1,
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.secondary,
                      foregroundColor: Theme.of(context).colorScheme.onSecondary,
                      child: Text(cityInitial),
                    ),
                    title: Text(
                      city,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: const Text('Toplama noktalarını görmek için tıklayın'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // Yönlendirme fonksiyonu çağrıldı ve şehir adı iletildi
                      _navigateToCollectionPoints(city);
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
