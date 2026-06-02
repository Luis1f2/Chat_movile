import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../widgets/auth_message_box.dart';
import '../widgets/loading_overlay.dart';
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  static const String routeName = '/register';

  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    if (!formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();

    final success = await authProvider.register(
      username: usernameController.text.trim(),
      password: passwordController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Usuario registrado correctamente.'),
        ),
      );

      Navigator.pushReplacementNamed(
        context,
        LoginPage.routeName,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return LoadingOverlay(
      isLoading: authProvider.isLoading,
      message: 'Creando usuario...',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Registro'),
        ),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.person_add_alt_1_rounded,
                            size: 64,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Crear cuenta',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Regístrate para usar la app de mensajería',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 24),

                          if (authProvider.errorMessage != null) ...[
                            AuthMessageBox(
                              message: authProvider.errorMessage!,
                              isError: true,
                            ),
                            const SizedBox(height: 16),
                          ],

                          if (authProvider.successMessage != null) ...[
                            AuthMessageBox(
                              message: authProvider.successMessage!,
                              isError: false,
                            ),
                            const SizedBox(height: 16),
                          ],

                          TextFormField(
                            controller: usernameController,
                            enabled: !authProvider.isLoading,
                            decoration: const InputDecoration(
                              labelText: 'Nombre de usuario',
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                            validator: (value) {
                              final username = value?.trim() ?? '';

                              if (username.isEmpty) {
                                return 'Ingresa un nombre de usuario.';
                              }

                              if (username.length < 3) {
                                return 'El usuario debe tener al menos 3 caracteres.';
                              }

                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            controller: passwordController,
                            obscureText: obscurePassword,
                            enabled: !authProvider.isLoading,
                            decoration: InputDecoration(
                              labelText: 'Contraseña',
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                onPressed: authProvider.isLoading
                                    ? null
                                    : () {
                                        setState(() {
                                          obscurePassword = !obscurePassword;
                                        });
                                      },
                                icon: Icon(
                                  obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                              ),
                            ),
                            validator: (value) {
                              final password = value?.trim() ?? '';

                              if (password.isEmpty) {
                                return 'Ingresa una contraseña.';
                              }

                              if (password.length < 6) {
                                return 'La contraseña debe tener al menos 6 caracteres.';
                              }

                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            controller: confirmPasswordController,
                            obscureText: obscureConfirmPassword,
                            enabled: !authProvider.isLoading,
                            decoration: InputDecoration(
                              labelText: 'Confirmar contraseña',
                              prefixIcon: const Icon(Icons.lock_reset_outlined),
                              suffixIcon: IconButton(
                                onPressed: authProvider.isLoading
                                    ? null
                                    : () {
                                        setState(() {
                                          obscureConfirmPassword =
                                              !obscureConfirmPassword;
                                        });
                                      },
                                icon: Icon(
                                  obscureConfirmPassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                              ),
                            ),
                            validator: (value) {
                              final confirmPassword = value?.trim() ?? '';
                              final password = passwordController.text.trim();

                              if (confirmPassword.isEmpty) {
                                return 'Confirma tu contraseña.';
                              }

                              if (confirmPassword != password) {
                                return 'Las contraseñas no coinciden.';
                              }

                              return null;
                            },
                          ),
                          const SizedBox(height: 22),

                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed:
                                  authProvider.isLoading ? null : _submit,
                              child: const Text('Crear cuenta'),
                            ),
                          ),
                          const SizedBox(height: 10),

                          TextButton(
                            onPressed: authProvider.isLoading
                                ? null
                                : () {
                                    context.read<AuthProvider>().clearMessages();

                                    Navigator.pushReplacementNamed(
                                      context,
                                      LoginPage.routeName,
                                    );
                                  },
                            child: const Text('Ya tengo cuenta'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}