import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _user = TextEditingController();
  final _pass = TextEditingController();
  bool _hide = true;

  @override
  void dispose() {
    _user.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pushNamedAndRemoveUntil('/inicio', (r) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppColors.teal,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: const Text('Consultas terapéuticas',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 20)),
          ),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.line),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text('Inicio de sesión',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.text)),
                          const SizedBox(height: 24),
                          LabeledField(
                            label: 'Usuario',
                            child: TextFormField(
                              controller: _user,
                              decoration: inputDeco().copyWith(
                                  prefixIcon: const Icon(Icons.person_outline)),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Escribe tu usuario'
                                  : null,
                            ),
                          ),
                          LabeledField(
                            label: 'Contraseña',
                            child: TextFormField(
                              controller: _pass,
                              obscureText: _hide,
                              onFieldSubmitted: (_) => _submit(),
                              decoration: inputDeco().copyWith(
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  icon: Icon(_hide
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined),
                                  onPressed: () => setState(() => _hide = !_hide),
                                ),
                              ),
                              validator: (v) => (v == null || v.isEmpty)
                                  ? 'Escribe tu contraseña'
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 6),
                          FilledButton(
                            style: filledStyle,
                            onPressed: _submit,
                            child: const Text('Ingresar'),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Acceso de demostración: escribe cualquier usuario y contraseña.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: AppColors.muted, fontSize: 12.5),
                          ),
                        ],
                      ),
                    ),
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