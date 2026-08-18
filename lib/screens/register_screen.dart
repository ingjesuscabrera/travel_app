import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _agree = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if ((_formKey.currentState?.validate() ?? false) && _agree) {
      Navigator.of(context).pop();
    } else if (!_agree) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please accept the terms')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgUrl =
        'https://lh3.googleusercontent.com/aida-public/AB6AXuD1mIPZOz04Cd1_317K7sCQXHwn0oUG3h1RbAknyjtkryXX59H_1Nrsv2Jg2CColHQucjNnbLS2eW-sXOj1rLzPdLUb72haY6iZZoUKVRsMXT4Qb5RReRNXGfnae2lqHSSuxn_OBWATKt0CEp_tY9JcsRxKKBJBXOad3szUXcaIBBAMlU-Kz3iumGlq7AEZChetJ7gR8vwJJAgvX49-tFgkp1omLh3-0ZoCPJTOjsB2hzhdKyTLQtz9zA';

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          final isWide = constraints.maxWidth > 900;

          Widget formCard = Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 20,
                    offset: const Offset(0, 8))
              ],
              border: Border.all(color: AppColors.outline.withOpacity(0.12)),
            ),
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Voyage',
                      style:
                          AppTypography.headlineLg(color: AppColors.primary)),
                  const SizedBox(height: 8),
                  Text('Crea tu cuenta', style: AppTypography.headlineLg()),
                  const SizedBox(height: 8),
                  Text('Únete para descubrir y planificar tu próxima aventura.',
                      style: AppTypography.bodyMd(
                          color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: 16),
                  Form(
                    key: _formKey,
                    child: Column(children: [
                      TextFormField(
                        controller: _nameCtrl,
                        decoration: InputDecoration(
                            prefixIcon:
                                Icon(Icons.person, color: AppColors.outline),
                            hintText: 'Nombre Completo',
                            filled: true,
                            fillColor: AppColors.surface,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: AppColors.surfaceVariant))),
                        validator: (v) =>
                            (v == null || v.isEmpty) ? 'Enter your name' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                            prefixIcon:
                                Icon(Icons.mail, color: AppColors.outline),
                            hintText: 'Correo Electrónico',
                            filled: true,
                            fillColor: AppColors.surface,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: AppColors.surfaceVariant))),
                        validator: (v) =>
                            (v == null || v.isEmpty) ? 'Enter email' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _passwordCtrl,
                        obscureText: true,
                        decoration: InputDecoration(
                            prefixIcon:
                                Icon(Icons.lock, color: AppColors.outline),
                            hintText: 'Contraseña',
                            filled: true,
                            fillColor: AppColors.surface,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: AppColors.surfaceVariant))),
                        validator: (v) => (v == null || v.length < 6)
                            ? 'Use at least 6 chars'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _confirmCtrl,
                        obscureText: true,
                        decoration: InputDecoration(
                            prefixIcon: Icon(Icons.lock_reset,
                                color: AppColors.outline),
                            hintText: 'Confirmar Contraseña',
                            filled: true,
                            fillColor: AppColors.surface,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: AppColors.surfaceVariant))),
                        validator: (v) => (v != _passwordCtrl.text)
                            ? 'Passwords do not match'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      Row(children: [
                        Checkbox(
                            value: _agree,
                            onChanged: (v) =>
                                setState(() => _agree = v ?? false)),
                        Expanded(
                            child: Text(
                                'Acepto los Términos de Servicio y la Política de Privacidad.',
                                style: AppTypography.bodyMd(
                                    color: AppColors.onSurfaceVariant)))
                      ]),
                      const SizedBox(height: 8),
                      ElevatedButton(
                          onPressed: _submit,
                          style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12))),
                          child: SizedBox(
                              width: double.infinity,
                              child: Center(
                                  child: Text('Sign Up',
                                      style: AppTypography.labelMd(
                                          color: AppColors.onPrimary))))),
                      const SizedBox(height: 12),
                      Row(children: [
                        Expanded(child: Divider(color: AppColors.outline)),
                        Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text('o',
                                style: AppTypography.labelMd(
                                    color: AppColors.onSurfaceVariant))),
                        Expanded(child: Divider(color: AppColors.outline))
                      ]),
                      const SizedBox(height: 12),
                      OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.surface,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12))),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.account_circle,
                                    color: AppColors.onSurfaceVariant),
                                const SizedBox(width: 8),
                                Flexible(
                                    child: Text(
                                  'Continuar con Google',
                                  style: AppTypography.labelMd(
                                      color: AppColors.onSurfaceVariant),
                                  softWrap: true,
                                  textAlign: TextAlign.center,
                                ))
                              ])),
                      const SizedBox(height: 12),
                      GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Text('Already have an account? Login',
                              style: AppTypography.bodyMd(
                                  color: AppColors.onSurfaceVariant))),
                    ]),
                  )
                ],
              ),
            ),
          );

          if (isWide) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 920),
                child: Row(
                  children: [
                    // left image
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                              image: NetworkImage(bgUrl), fit: BoxFit.cover),
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ),
                    const SizedBox(width: 24),
                    // form
                    Flexible(flex: 1, child: formCard),
                  ],
                ),
              ),
            );
          }

          // narrow screens: show form full width
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: formCard,
              ),
            ),
          );
        }),
      ),
    );
  }
}
