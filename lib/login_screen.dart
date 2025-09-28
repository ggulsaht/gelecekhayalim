import 'package:flutter/material.dart';

// Ana Giriş Ekranı Widget'ı
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  String? _errorMessage;
  bool _isPasswordVisible = false; // Şifre görünürlüğünü yönetmek için

  // ----------------------------------------------------
  // 1. GİRİŞ YAP FONKSİYONU
  // ----------------------------------------------------
  void _loginUser() async {
    // 1. Form Doğrulamasını Kontrol Et
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
        _errorMessage = null; // Eski hataları temizle
      });

      // !!! BURAYA KİMLİK DOĞRULAMA SERVİSİ İŞLEMİ GELECEK !!!
      await Future.delayed(const Duration(seconds: 2)); // Bağlantı gecikmesini simüle et

      // Kullanıcının girdiği değerleri al
      final String email = _emailController.text;
      final String password = _passwordController.text;

      // 2. MOCK (ÖRNEK) KİMLİK DOĞRULAMA KONTROLÜ
      if (email == "test@dripwise.com" && password == "123456") {
        // ✅ BAŞARILI GİRİŞ
        if (mounted) {
          // Mevcut ekranı yığından kaldırarak Ana Ekrana yönlendir
          Navigator.pushReplacementNamed(context, '/home');
        }
      } else {
        // ❌ BAŞARISIZ GİRİŞ
        setState(() {
          _errorMessage = "Girdiğiniz e-posta veya şifre hatalı. Lütfen kontrol edin.";
          _isLoading = false;
        });
      }
    }
  }

  // ----------------------------------------------------
  // 2. ŞİFREMİ UNUTTUM / ŞİFRE SIFIRLAMA FONKSİYONU
  // ----------------------------------------------------
  void _showForgotPasswordDialog() {
    final TextEditingController emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Şifremi Sıfırla'),
          content: TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(hintText: 'E-posta adresinizi girin'),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('İptal'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Gönder'),
              onPressed: () {
                if (emailController.text.isEmpty || !emailController.text.contains('@')) {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Lütfen geçerli bir e-posta adresi giriniz!')),
                  );
                  return;
                }
                // !!! BURAYA ŞİFRE SIFIRLAMA SERVİSİ GELECEK !!!

                Navigator.of(context).pop(); // Diyaloğu kapat
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${emailController.text} adresine şifre sıfırlama bağlantısı gönderildi.')),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DripWise Giriş'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Uygulama Adı/Logo
                const Text(
                  'DripWise',
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                ),
                const SizedBox(height: 50),

                // E-posta Girişi
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'E-posta',
                    hintText: 'test@dripwise.com',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Lütfen e-posta adresinizi girin.';
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return 'Geçerli bir e-posta adresi girin.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Şifre Girişi
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible, // Şifreyi gizle/göster
                  decoration: InputDecoration(
                    labelText: 'Şifre',
                    hintText: '123456',
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Lütfen şifrenizi girin.';
                    }
                    if (value.length < 6) {
                      return 'Şifreniz en az 6 karakter olmalıdır.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // Şifremi Unuttum Butonu
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _showForgotPasswordDialog,
                    child: const Text(
                      'Şifremi Unuttum?',
                      style: TextStyle(color: Colors.blueGrey),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Hata Mesajı
                if (_errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ),

                // Giriş Butonu
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _loginUser,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                      'Giriş Yap',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Kayıt Ol Butonu
                TextButton(
                  onPressed: () {
                    // KAYIT OL EKRANINA YÖNLENDİRME
                    Navigator.pushNamed(context, '/register');
                  },
                  child: const Text(
                    'Hesabın yok mu? Hemen Kayıt Ol',
                    style: TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
