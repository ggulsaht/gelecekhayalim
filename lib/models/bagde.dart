import 'package:flutter/material.dart';

// --- 1. Rozet Veri Modeli ---
// Sınıf adını, Flutter'ın kendi Badge widget'ıyla çakışmaması için AppBadge olarak değiştirdik.
class AppBadge {
  final String title; // Rozetin Adı
  final String description; // Rozetin Açıklaması
  final int requiredTasks; // Kazanmak için gereken görev sayısı
  final IconData icon; // Rozetin simgesi

  // Yapıcı metot (constructor) sınıf adıyla aynı olmalıdır.
  const AppBadge({
    required this.title,
    required this.description,
    required this.requiredTasks,
    required this.icon,
  });
}

// --- 2. Örnek Rozet Verileri (RewardsScreen bu listeyi kullanır) ---
// Liste elemanları AppBadge tipinde olmalıdır.
final List<AppBadge> allBadges = [
  const AppBadge(
    title: 'Acemi Drip',
    description: 'İlk adımı attın! Toplamda 3 görevi tamamladın.',
    requiredTasks: 3,
    icon: Icons.star_border,
  ),
  const AppBadge(
    title: 'Su Damlası',
    description: 'Rutine alıştın ve su tasarrufuna başladın!',
    requiredTasks: 8,
    icon: Icons.water_drop_outlined,
  ),
  const AppBadge(
    title: 'Akışkan Usta',
    description: 'Tasarruf görevleri artık senin için çocuk oyuncağı.',
    requiredTasks: 18,
    icon: Icons.local_fire_department_outlined,
  ),
  const AppBadge(
    title: 'Denizler Fatihi',
    description: 'En zorlu görevleri bile tamamladın, tebrikler!',
    requiredTasks: 38,
    icon: Icons.waves,
  ),
];
