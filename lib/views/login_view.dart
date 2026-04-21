import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import 'home_view.dart';
import 'register_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AuthViewModel>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F4F0),
      appBar: AppBar(backgroundColor: const Color(0xFFF5F4F0), elevation: 0, scrolledUnderElevation: 0),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),

              // Logo / İkon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(color: const Color(0xFF2D5016), borderRadius: BorderRadius.circular(18)),
                child: const Icon(Icons.notes_rounded, color: Colors.white, size: 30),
              ),

              const SizedBox(height: 28),

              // Başlık
              const Text(
                "Tekrar\nhoş geldin.",
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                  letterSpacing: -1.0,
                  height: 1.2,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Notlarına devam etmek için giriş yap.",
                style: TextStyle(fontSize: 14, color: Color(0xFF9E9A91), height: 1.5),
              ),

              const SizedBox(height: 40),

              // Email label
              const Text(
                "E-POSTA",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF7A7670),
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),

              // Email field
              _buildInputContainer(
                child: TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(fontSize: 15, color: Color(0xFF1A1A1A)),
                  decoration: InputDecoration(
                    hintText: "ornek@mail.com",
                    hintStyle: const TextStyle(fontSize: 14, color: Color(0xFFB8B4AB)),
                    prefixIcon: const Icon(Icons.mail_outline_rounded, color: Color(0xFFB8B4AB), size: 20),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Şifre label
              const Text(
                "ŞİFRE",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF7A7670),
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),

              // Şifre field
              _buildInputContainer(
                child: TextField(
                  controller: passwordController,
                  obscureText: _obscurePassword,
                  style: const TextStyle(fontSize: 15, color: Color(0xFF1A1A1A)),
                  decoration: InputDecoration(
                    hintText: "••••••••",
                    hintStyle: const TextStyle(fontSize: 14, color: Color(0xFFB8B4AB)),
                    prefixIcon: const Icon(Icons.lock_outline_rounded, color: Color(0xFFB8B4AB), size: 20),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: const Color(0xFFB8B4AB),
                        size: 20,
                      ),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 36),

              // Giriş Yap butonu
              vm.isLoading
                  ? const Center(child: CircularProgressIndicator(color: Color(0xFF2D5016), strokeWidth: 2))
                  : SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: () async {
                          final success = await vm.login(emailController.text.trim(), passwordController.text.trim());

                          print("LOGIN SUCCESS: $success");

                          if (!mounted) return;

                          if (success) {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (_) => HomeView()),
                              (route) => false,
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  children: [
                                    const Icon(Icons.error_outline_rounded, color: Colors.white, size: 18),
                                    const SizedBox(width: 10),
                                    Text(vm.error ?? "Giriş başarısız"),
                                  ],
                                ),
                                backgroundColor: const Color(0xFFCC4444),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                margin: const EdgeInsets.all(16),
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2D5016),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text(
                          "Giriş Yap",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: 0.2),
                        ),
                      ),
                    ),

              const SizedBox(height: 24),

              // Divider
              Row(
                children: [
                  Expanded(child: Container(height: 1, color: const Color(0xFFE0DDD6))),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    child: Text("veya", style: TextStyle(fontSize: 13, color: Color(0xFFB8B4AB))),
                  ),
                  Expanded(child: Container(height: 1, color: const Color(0xFFE0DDD6))),
                ],
              ),

              const SizedBox(height: 20),

              // Kayıt ol butonu
              SizedBox(
                width: double.infinity,
                height: 54,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterView()));
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF2D5016),
                    side: const BorderSide(color: Color(0xFFD4D0C8), width: 1.5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text(
                    "Hesap Oluştur",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.2),
                  ),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputContainer({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEAE7E0), width: 1),
        boxShadow: [
          BoxShadow(color: const Color(0xFF1A1A1A).withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }
}
