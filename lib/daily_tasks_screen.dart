import 'package:flutter/material.dart';
// import '../models/badge.dart'; // badge.dart bağımlılığı kaldırıldı

class Task {
  final String title;
  final String description;
  final int points;
  bool isCompleted;

  Task({
    required this.title,
    required this.description,
    required this.points,
    this.isCompleted = false,
  });
}

class DailyTasksScreen extends StatefulWidget {
  const DailyTasksScreen({super.key});

  @override
  State<DailyTasksScreen> createState() => _DailyTasksScreenState();
}

class _DailyTasksScreenState extends State<DailyTasksScreen> {
  // Örnek Görev Listesi (Çeşitlendirilmiş)
  late List<Task> _dailyTasks;

  @override
  void initState() {
    super.initState();
    _dailyTasks = [
      // Kategori 1: Banyo ve Kişisel Bakım
      Task(
        title: 'Kısa Duş (5 dk)',
        description: 'Duş süresini 5 dakikanın altında tutarak 50 litre su tasarrufu yap.',
        points: 50,
      ),
      Task(
        title: 'Diş Fırçalama Bilinci',
        description: 'Diş fırçalarken musluğu kesinlikle kapalı tut.',
        points: 30,
      ),

      // Kategori 2: Mutfak ve Cihazlar
      Task(
        title: 'Bulaşık Makinesi Dolumu',
        description: 'Bulaşık makinesini tam dolmadan çalıştırmaktan kaçın.',
        points: 80,
      ),
      Task(
        title: 'Tencereyi Doldurma',
        description: 'Yemek pişirirken tencereyi gerekenden fazla suyla doldurma.',
        points: 40,
      ),
      Task(
        title: 'Sebze Yıkama Suyu',
        description: 'Sebze yıkama suyunu saksı veya bahçe sulamasında tekrar kullan.',
        points: 120,
      ),

      // Kategori 3: Bakım ve Sızıntı Tespiti
      Task(
        title: 'Sızıntı Kontrolü',
        description: 'Tüm musluk ve rezervuarları bir damlama sızıntısı için kontrol et.',
        points: 150,
      ),
      Task(
        title: 'Musluk Tamiri',
        description: 'Damlayan bir musluğu tespit et ve tamir et (Veya tamirci çağır).',
        points: 250,
        isCompleted: true, // Örnek olarak tamamlanmış bırakıldı
      ),

      // Kategori 4: Çevresel Katkı
      Task(
        title: 'Atık Yağ Teslimi',
        description: 'En az 1 litre atık yağı (uygulamadaki) toplama noktasına teslim et.',
        points: 500,
      ),
      Task(
        title: 'Yağmur Suyu Topla',
        description: 'En az 1 litre yağmur suyu biriktir (Sadece bahçe/saksı kullanımı için).',
        points: 100,
      ),
      Task(
        title: 'Komşunu Bilgilendir',
        description: 'Bir arkadaşınla DripWise uygulamasını veya bir tasarruf ipucunu paylaş.',
        points: 70,
      ),
    ];
  }

  void _toggleTaskCompletion(int index) {
    setState(() {
      _dailyTasks[index].isCompleted = !_dailyTasks[index].isCompleted;

      // Kısa bir geri bildirim gösterelim
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _dailyTasks[index].isCompleted
                ? 'GÖREV TAMAMLANDI! +${_dailyTasks[index].points} Puan'
                : 'Görev durumu güncellendi.',
          ),
          duration: const Duration(seconds: 1),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = _dailyTasks.where((task) => task.isCompleted).length;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Günlük/Haftalık Görevler'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: Column(
        children: [
          // İlerleme Kartı
          Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.shadow.withOpacity(0.1),
                  blurRadius: 5,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Haftalık Hedefler',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                    Icon(Icons.task_alt, color: colorScheme.secondary, size: 30),
                  ],
                ),
                const SizedBox(height: 15),
                Text(
                  '$completedCount / ${_dailyTasks.length} Görev Tamamlandı',
                  style: TextStyle(
                    fontSize: 16,
                    color: colorScheme.onSecondaryContainer.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: completedCount / _dailyTasks.length,
                  backgroundColor: colorScheme.surfaceVariant,
                  valueColor: AlwaysStoppedAnimation<Color>(colorScheme.secondary),
                  borderRadius: BorderRadius.circular(5),
                ),
                const SizedBox(height: 10),
                Text(
                  'Yeni Rozete Yakınsın! Ödülleri kontrol et.',
                  style: TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: colorScheme.secondary,
                  ),
                ),
              ],
            ),
          ),

          // Görev Listesi Başlığı
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Tüm Aktif Görevler',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ),

          // Görev Listesi
          Expanded(
            child: ListView.builder(
              itemCount: _dailyTasks.length,
              itemBuilder: (context, index) {
                final task = _dailyTasks[index];
                return Card(
                  elevation: 1,
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  color: task.isCompleted ? colorScheme.surfaceVariant.withOpacity(0.5) : colorScheme.surface,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: task.isCompleted ? Colors.green.shade600 : colorScheme.primary,
                      child: Icon(
                        task.isCompleted ? Icons.check : Icons.star,
                        color: colorScheme.onPrimary,
                      ),
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                        color: task.isCompleted ? Colors.grey.shade600 : colorScheme.onSurface,
                      ),
                    ),
                    subtitle: Text(
                      task.description,
                      style: TextStyle(
                        color: task.isCompleted ? Colors.grey.shade500 : colorScheme.onSurfaceVariant,
                      ),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '+${task.points} Puan',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: task.isCompleted ? Colors.green.shade700 : colorScheme.secondary,
                            fontSize: 12,
                          ),
                        ),
                        // Basılabilir Onay İkonu
                        IconButton(
                          icon: Icon(
                            task.isCompleted ? Icons.undo : Icons.check_circle_outline,
                            color: task.isCompleted ? Colors.orange : Colors.green,
                          ),
                          onPressed: () => _toggleTaskCompletion(index),
                          tooltip: task.isCompleted ? 'Görevi Geri Al' : 'Görevi Tamamla',
                        ),
                      ],
                    ),
                    onTap: () => _toggleTaskCompletion(index),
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
