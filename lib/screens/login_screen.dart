import 'package:flutter/material.dart';
import '../theme/design_system.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const HomeScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgUrl =
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDDEbchtPGWriG_BvvOfl6LkNkUWrFGDZ_zL3MXPcRRTFqzFdTZUWjVb3MC2eYtwiLra9p8KD7LPoCXEyUeoEEIXEyqwJGL6WshyhFVQokx0265DdHA6W1IghegBvILe8lYBESR1zPu-saqTE23QtXYher5gIW8Wkx-RGocFM73EOD-fGQXjw8d6X35zeADZAfDO6dKBM6vQ-5MQeOTPok4CzHMPpDFEBJfWU20cKHv6OpE7Ustu7-ztQ';

    return Scaffold(
      body: Stack(
        children: [
          // Background image + tonal gradient
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: NetworkImage(bgUrl), fit: BoxFit.cover),
              ),
              child: const SizedBox.expand(),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.9),
                    Colors.white.withOpacity(0.75),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white.withOpacity(0.5)),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 24,
                          offset: Offset(0, 8))
                    ],
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Brand
                      Column(
                        children: [
                          Icon(Icons.sailing,
                              size: 40, color: AppColors.primary),
                          const SizedBox(height: 8),
                          Text('Voyage',
                              style: AppTypography.displayLg(
                                  color: AppColors.primary)),
                          const SizedBox(height: 6),
                          Text('Your next adventure awaits.',
                              style: AppTypography.bodyMd(
                                  color: AppColors.onSurfaceVariant)),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                hintText: 'Email address',
                                prefixIcon:
                                    Icon(Icons.mail, color: AppColors.outline),
                                filled: true,
                                fillColor: AppColors.surface,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                        color: const Color(0xFFE9ECEF))),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide:
                                        BorderSide(color: AppColors.primary)),
                              ),
                              validator: (v) => (v == null || v.isEmpty)
                                  ? 'Enter an email'
                                  : null,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: true,
                              decoration: InputDecoration(
                                hintText: 'Password',
                                prefixIcon:
                                    Icon(Icons.lock, color: AppColors.outline),
                                filled: true,
                                fillColor: AppColors.surface,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                        color: const Color(0xFFE9ECEF))),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide:
                                        BorderSide(color: AppColors.primary)),
                              ),
                              validator: (v) => (v == null || v.isEmpty)
                                  ? 'Enter a password'
                                  : null,
                            ),
                            const SizedBox(height: 8),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {},
                                child: Text('Forgot password?',
                                    style: AppTypography.labelMd(
                                        color: AppColors.primary)),
                              ),
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: _submit,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16)),
                                elevation: 4,
                              ),
                              child: SizedBox(
                                  width: double.infinity,
                                  child: Center(
                                      child: Text('Login',
                                          style: AppTypography.labelMd(
                                              color: AppColors.onPrimary)))),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      // Divider
                      Row(children: [
                        Expanded(child: Divider(color: AppColors.outline)),
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text('Or continue with',
                                style: AppTypography.bodyMd(
                                    color: AppColors.onSurfaceVariant))),
                        Expanded(child: Divider(color: AppColors.outline))
                      ]),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                  backgroundColor: AppColors.surface,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16))),
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.account_circle,
                                        color: AppColors.onSurfaceVariant),
                                    const SizedBox(width: 8),
                                    Text('Google',
                                        style: AppTypography.labelMd(
                                            color: AppColors.onSurfaceVariant))
                                  ]),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                  backgroundColor: AppColors.surface,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16))),
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.apple,
                                        color: AppColors.onSurfaceVariant),
                                    const SizedBox(width: 8),
                                    Text('Apple',
                                        style: AppTypography.labelMd(
                                            color: AppColors.onSurfaceVariant))
                                  ]),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => const RegisterScreen()));
                        },
                        child: Text.rich(TextSpan(children: [
                          TextSpan(
                              text: "Don't have an account? ",
                              style: AppTypography.bodyMd(
                                  color: AppColors.onSurfaceVariant)),
                          TextSpan(
                              text: ' Register',
                              style: AppTypography.labelMd(
                                  color: AppColors.primary))
                        ])),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
