import 'package:flutter/material.dart';
// Projenin kök dizininden başlayan tam yolu kullanıyoruz.
import 'package:gelecekhayalim/models/bagde.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  // Rozet listesi öğesini oluşturan yardımcı fonksiyon
  Widget _buildBadgeItem(BuildContext context, AppBadge badge, int userCompletedTasks) {
    final bool isEarned = userCompletedTasks >= badge.requiredTasks;
    final colorScheme = Theme.of(context).colorScheme;
    final earnedColor = Colors.green.shade700;
    final unearnedColor = colorScheme.outlineVariant;
    final primaryColor = colorScheme.primary;

    return Card(
      elevation: isEarned ? 2 : 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isEarned
            ? BorderSide(color: earnedColor.withOpacity(0.5), width: 1.5)
            : BorderSide(color: Colors.grey.shade200),
      ),
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        leading: Icon(
          badge.icon,
          color: isEarned ? earnedColor : unearnedColor,
          size: 40,
        ),
        title: Text(
          badge.title,
          style: TextStyle(
            fontWeight: isEarned ? FontWeight.bold : FontWeight.w500,
            color: isEarned ? primaryColor : Colors.grey.shade600,
          ),
        ),
        subtitle: Text(
          isEarned ? 'Kazanıldı: ${badge.description.split('!')[0]}' : badge.description,
          style: TextStyle(
            color: isEarned ? colorScheme.onSurface : Colors.grey.shade500,
          ),
        ),
        trailing: isEarned
            ? Icon(Icons.check_circle, color: earnedColor)
            : Text(
          '${badge.requiredTasks} Görev',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: colorScheme.secondary,
          ),
        ),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${badge.title} rozeti detayları.')),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const int userCompletedTasks = 12; // Örnek tamamlanmış görev sayısı.
    final List<AppBadge> allBadgesList = allBadges;

    final earnedBadgesCount = allBadgesList.where((b) => userCompletedTasks >= b.requiredTasks).length;
    final earnedBadges = allBadgesList.where((b) => userCompletedTasks >= b.requiredTasks).toList();
    final latestEarnedBadge = earnedBadges.isNotEmpty ? earnedBadges.last : null;

    final nextBadge = allBadgesList.firstWhere(
          (badge) => userCompletedTasks < badge.requiredTasks,
      orElse: () => allBadgesList.last,
    );

    final tasksRemaining = (earnedBadgesCount < allBadgesList.length)
        ? nextBadge.requiredTasks - userCompletedTasks
        : 0;

    final totalRequiredTasks = allBadgesList.last.requiredTasks;
    final progressValue = totalRequiredTasks > 0 ? userCompletedTasks / totalRequiredTasks : 0.0;

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Başarılar ve Ödüller'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // --- 1. İlerleme Özeti Kartı ---
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              color: colorScheme.surface, // Daha parlak bir zemin
              margin: const EdgeInsets.only(bottom: 25),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Genel İlerleme Durumu',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary
                      ),
                    ),
                    const SizedBox(height: 15),

                    // İlerleme Çubuğu
                    LinearProgressIndicator(
                      value: progressValue,
                      backgroundColor: Colors.grey.shade300,
                      valueColor: AlwaysStoppedAnimation<Color>(colorScheme.secondary),
                      minHeight: 12,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    const SizedBox(height: 10),

                    // İlerleme metinleri
                    Text(
                      '${(progressValue * 100).toStringAsFixed(0)}% Tamamlandı ($earnedBadgesCount / ${allBadgesList.length} Rozet)',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colorScheme.secondary),
                    ),
                    const Divider(height: 25),

                    // Bir sonraki rozet bilgisi
                    if (earnedBadgesCount < allBadgesList.length)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Sıradaki Hedef:', style: TextStyle(fontSize: 14, color: Colors.grey)),
                          Text(
                            '"${nextBadge.title}" için $tasksRemaining görev kaldı! 🚀',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orange),
                          ),
                        ],
                      )
                    else
                      const Text(
                        '🏆 TEBRİKLER! TÜM ROZETLER KAZANILDI.',
                        style: TextStyle(fontSize: 16, color: Colors.green, fontWeight: FontWeight.bold),
                      ),
                  ],
                ),
              ),
            ),

            // --- 2. Son Kazanılan Rozet Vurgusu ---
            if (latestEarnedBadge != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 25),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.amber.shade200),
                ),
                child: Row(
                  children: [
                    Icon(latestEarnedBadge.icon, size: 40, color: Colors.amber.shade700),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('SON KAZANDIĞIN ROZET', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.amber)),
                          Text(latestEarnedBadge.title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colorScheme.primary)),
                          Text(latestEarnedBadge.description, style: const TextStyle(fontSize: 14, color: Colors.black87)),
                        ],
                      ),
                    )
                  ],
                ),
              ),

            // --- 3. Rozet Listesi Başlığı ---
            const Text(
              'Tüm Başarımlar',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Divider(thickness: 2),

            // --- 4. Rozet Listesi ---
            ...allBadgesList.map((badge) => _buildBadgeItem(context, badge, userCompletedTasks)).toList(),
          ],
        ),
      ),
    );
  }
}
