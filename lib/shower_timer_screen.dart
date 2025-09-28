import 'package:flutter/material.dart';
import 'dart:async'; // Zamanlayıcı (Timer) için gerekli

class ShowerTimerScreen extends StatefulWidget {
  const ShowerTimerScreen({super.key});

  @override
  State<ShowerTimerScreen> createState() => _ShowerTimerScreenState();
}

class _ShowerTimerScreenState extends State<ShowerTimerScreen> {
  // --- Zamanlayıcı Durum Değişkenleri ---
  int _targetMinutes = 4; // Başlangıç hedef süresi (4 dakika)
  int _secondsRemaining = 0;
  bool _isRunning = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _secondsRemaining = _targetMinutes * 60;
  }

  // --- Zamanlayıcı Başlatma ---
  void _startTimer() {
    if (_isRunning) return; // Zaten çalışıyorsa tekrar başlatma

    setState(() {
      _isRunning = true;
      // Eğer süre 0 ise, yeniden başlatmak için hedef süreye sıfırla
      if (_secondsRemaining <= 0) {
        _secondsRemaining = _targetMinutes * 60;
      }
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        // Süre bittiğinde
        _stopTimer(finished: true);
      }
    });
  }

  // --- Zamanlayıcı Durdurma/Sıfırlama ---
  void _stopTimer({bool finished = false}) {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
    });

    if (finished) {
      // Başarıyla tamamlandı mesajı
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🎉 Görevi tamamladın! Su tasarrufu puanı kazandın.'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      // Kullanıcı durdurdu
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Duş ${(_targetMinutes * 60) - _secondsRemaining} saniye sürdü.'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  // --- Zaman Formatlama ---
  String _formatTime(int totalSeconds) {
    int minutes = (totalSeconds ~/ 60);
    int seconds = (totalSeconds % 60);
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // --- Buton Durumu ve Metni ---
  Widget _buildStartStopButton() {
    final colorScheme = Theme.of(context).colorScheme;

    return ElevatedButton.icon(
      onPressed: _isRunning ? () => _stopTimer() : _startTimer,
      icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow, size: 30),
      label: Text(_isRunning ? 'DURAKLAT' : (_secondsRemaining < _targetMinutes * 60 ? 'DEVAM ET' : 'BAŞLAT'),
          style: const TextStyle(fontSize: 18)),
      style: ElevatedButton.styleFrom(
        backgroundColor: _isRunning ? Colors.orange : colorScheme.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSuccess = _secondsRemaining <= (_targetMinutes * 60) * 0.2 && _isRunning; // Basit bir başarı görseli

    return Scaffold(
      appBar: AppBar(
        title: const Text('Duş Zamanlayıcısı'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // --- Hedef Bilgisi ---
            Container(
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.only(bottom: 40),
              decoration: BoxDecoration(
                color: colorScheme.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                'Hedef: $_targetMinutes dakikanın altında duş al!',
                style: TextStyle(fontSize: 18, color: colorScheme.secondary, fontWeight: FontWeight.w600),
              ),
            ),

            // --- Sayaç Görünümü (Büyük Metin) ---
            Text(
              _formatTime(_secondsRemaining),
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.w100,
                color: _isRunning ? (isSuccess ? Colors.redAccent : colorScheme.primary) : Colors.grey,
              ),
            ),

            // --- İlerleme Çubuğu (Dairesel) ---
            Padding(
              padding: const EdgeInsets.all(40.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 250,
                    height: 250,
                    child: CircularProgressIndicator(
                      value: 1.0 - (_secondsRemaining / (_targetMinutes * 60)),
                      strokeWidth: 15,
                      backgroundColor: colorScheme.surfaceVariant,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _isRunning ? (isSuccess ? Colors.redAccent : Colors.lightGreen) : Colors.grey.shade300,
                      ),
                    ),
                  ),
                  Icon(
                    _isRunning ? Icons.shower : Icons.timer_off,
                    size: 80,
                    color: _isRunning ? Colors.lightGreen : Colors.grey,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            // --- Başlat/Durdur Butonu ---
            _buildStartStopButton(),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}