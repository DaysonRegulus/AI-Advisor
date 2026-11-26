// lib/features/authentication/screens/signup_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/neo_colors.dart';
import '../../../core/theme/neo_decorations.dart';
import '../../../core/widgets/dot_grid_background.dart';
import '../../../core/widgets/neo_button.dart';
import '../../../core/widgets/neo_card.dart';
import '../../../core/widgets/neo_pill.dart';
import '../providers/auth_provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    
    setState(() { _isLoading = true; });

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    await authProvider.signUp(
      _usernameController.text,
      _emailController.text,
      _passwordController.text,
    );
    
    if (!mounted) return;
    setState(() { _isLoading = false; });

    if (authProvider.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.error!), backgroundColor: Colors.redAccent),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Account created successfully! Please log in.'),
          backgroundColor: NeoColors.dark,
        ),
      );
      _navigateToLogin();
    }
  }

  void _navigateToLogin() {
    if (_isLoading) return;
    Provider.of<AuthProvider>(context, listen: false).toggleAuthView();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NeoColors.canvas,
      body: DotGridBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: NeoCard(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Logo and Branding
                        Center(
                          child: Column(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF10B981),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: NeoColors.dark, width: 2.5),
                                  boxShadow: NeoDecorations.shadowSm,
                                ),
                                child: const Icon(
                                  Icons.forest_rounded,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Join Clarity AI',
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w900,
                                  color: NeoColors.dark,
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'UNLOCK YOUR 7 AI ADVISORS',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.0,
                                  color: NeoColors.mutedText,
                                ),
                              ),
                              const SizedBox(height: 12),
                              NeoPill(
                                label: '✨ Level 1 Initiate Registration',
                                backgroundColor: NeoColors.mint,
                                textColor: NeoColors.dark,
                                borderWidth: 1.8,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Username Field
                        TextFormField(
                          controller: _usernameController,
                          style: const TextStyle(fontWeight: FontWeight.w700, color: NeoColors.dark),
                          decoration: InputDecoration(
                            labelText: 'Username / Nickname',
                            labelStyle: const TextStyle(fontWeight: FontWeight.w700, color: NeoColors.mutedText),
                            prefixIcon: const Icon(Icons.person_outline, color: NeoColors.dark),
                            filled: true,
                            fillColor: NeoColors.canvas,
                            border: OutlineInputBorder(
                              borderRadius: NeoDecorations.radiusSm,
                              borderSide: const BorderSide(color: NeoColors.dark, width: 2.0),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: NeoDecorations.radiusSm,
                              borderSide: const BorderSide(color: NeoColors.dark, width: 2.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: NeoDecorations.radiusSm,
                              borderSide: const BorderSide(color: NeoColors.dark, width: 2.5),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a username';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Email Field
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          style: const TextStyle(fontWeight: FontWeight.w700, color: NeoColors.dark),
                          decoration: InputDecoration(
                            labelText: 'Email Address',
                            labelStyle: const TextStyle(fontWeight: FontWeight.w700, color: NeoColors.mutedText),
                            prefixIcon: const Icon(Icons.email_outlined, color: NeoColors.dark),
                            filled: true,
                            fillColor: NeoColors.canvas,
                            border: OutlineInputBorder(
                              borderRadius: NeoDecorations.radiusSm,
                              borderSide: const BorderSide(color: NeoColors.dark, width: 2.0),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: NeoDecorations.radiusSm,
                              borderSide: const BorderSide(color: NeoColors.dark, width: 2.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: NeoDecorations.radiusSm,
                              borderSide: const BorderSide(color: NeoColors.dark, width: 2.5),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty || !value.contains('@')) {
                              return 'Please enter a valid email';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Password Field
                        TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          style: const TextStyle(fontWeight: FontWeight.w700, color: NeoColors.dark),
                          decoration: InputDecoration(
                            labelText: 'Password (min. 6 characters)',
                            labelStyle: const TextStyle(fontWeight: FontWeight.w700, color: NeoColors.mutedText),
                            prefixIcon: const Icon(Icons.lock_outline, color: NeoColors.dark),
                            filled: true,
                            fillColor: NeoColors.canvas,
                            border: OutlineInputBorder(
                              borderRadius: NeoDecorations.radiusSm,
                              borderSide: const BorderSide(color: NeoColors.dark, width: 2.0),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: NeoDecorations.radiusSm,
                              borderSide: const BorderSide(color: NeoColors.dark, width: 2.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: NeoDecorations.radiusSm,
                              borderSide: const BorderSide(color: NeoColors.dark, width: 2.5),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a password';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters long';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),

                        // Tactile Sign Up Button
                        NeoButton(
                          backgroundColor: NeoColors.lemon,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          onPressed: _isLoading ? null : _signUp,
                          child: Center(
                            child: _isLoading
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(strokeWidth: 2.5, color: NeoColors.dark),
                                  )
                                : const Text(
                                    'Create Account & Start',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 16,
                                      color: NeoColors.dark,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Switch to Sign In
                        GestureDetector(
                          onTap: _navigateToLogin,
                          child: Center(
                            child: RichText(
                              text: const TextSpan(
                                style: TextStyle(fontSize: 13, color: NeoColors.mutedText),
                                children: [
                                  TextSpan(text: "Already have an account? "),
                                  TextSpan(
                                    text: "Log In",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      color: NeoColors.dark,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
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
    );
  }
}