import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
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
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F4F0),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: Color(0xFF1A1A1A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),

              // İkon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(color: const Color(0xFFEAE7E0), borderRadius: BorderRadius.circular(18)),
                child: const Icon(Icons.person_add_alt_1_rounded, color: Color(0xFF2D5016), size: 28),
              ),

              const SizedBox(height: 28),

              // Başlık
              const Text(
                "Hesap\noluştur.",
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
                "Notlarını saklamak için ücretsiz hesap aç.",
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

              _buildInputContainer(
                child: TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(fontSize: 15, color: Color(0xFF1A1A1A)),
                  decoration: const InputDecoration(
                    hintText: "ornek@mail.com",
                    hintStyle: TextStyle(fontSize: 14, color: Color(0xFFB8B4AB)),
                    prefixIcon: Icon(Icons.mail_outline_rounded, color: Color(0xFFB8B4AB), size: 20),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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

              const SizedBox(height: 12),

              // Şifre ipucu
              Row(
                children: [
                  const Icon(Icons.info_outline_rounded, size: 13, color: Color(0xFFB8B4AB)),
                  const SizedBox(width: 6),
                  const Text("En az 6 karakter kullan.", style: TextStyle(fontSize: 12, color: Color(0xFFB8B4AB))),
                ],
              ),

              const SizedBox(height: 36),

              // Kayıt ol butonu
              vm.isLoading
                  ? const Center(child: CircularProgressIndicator(color: Color(0xFF2D5016), strokeWidth: 2))
                  : SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: () async {
                          await vm.register(emailController.text.trim(), passwordController.text.trim());

                          if (!mounted) return;
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2D5016),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text(
                          "Hesap Oluştur",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: 0.2),
                        ),
                      ),
                    ),

              const SizedBox(height: 20),

              // Zaten hesabım var
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: RichText(
                    text: const TextSpan(
                      text: "Zaten hesabın var mı?  ",
                      style: TextStyle(fontSize: 14, color: Color(0xFF9E9A91)),
                      children: [
                        TextSpan(
                          text: "Giriş yap",
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF2D5016)),
                        ),
                      ],
                    ),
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
