import 'package:flutter/material.dart';
import 'package:task_manager_app/config/constants.dart';
import 'package:task_manager_app/repositories/auth_repository.dart';

class LoginScreen extends StatefulWidget {
  final AuthRepository authRepository;

  const LoginScreen({Key? key, required this.authRepository}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final _loginFormKey = GlobalKey<FormState>();
  final _signupFormKey = GlobalKey<FormState>();

  final _loginEmailCtrl = TextEditingController(text: '');
  final _loginPasswordCtrl = TextEditingController(text: '');

  final _signupNameCtrl = TextEditingController(text: '');
  final _signupEmailCtrl = TextEditingController(text: '');
  final _signupPasswordCtrl = TextEditingController(text: '');

  bool _isBusy = false;
  String? _error;

  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _loginEmailCtrl.dispose();
    _loginPasswordCtrl.dispose();
    _signupNameCtrl.dispose();
    _signupEmailCtrl.dispose();
    _signupPasswordCtrl.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    setState(() => _error = null);
    if (!_loginFormKey.currentState!.validate()) return;
    setState(() => _isBusy = true);

    try {
      await widget.authRepository.login(_loginEmailCtrl.text.trim(), _loginPasswordCtrl.text);
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/tasks');
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _onSignup() async {
    setState(() => _error = null);
    if (!_signupFormKey.currentState!.validate()) return;
    setState(() => _isBusy = true);

    try {
      await widget.authRepository.register(
        _signupNameCtrl.text.trim(),
        _signupEmailCtrl.text.trim(),
        _signupPasswordCtrl.text,
      );
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/tasks');
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  String? _validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email is required';
    if (!v.contains('@') || !v.contains('.')) return 'Enter a valid email';
    return null;
  }

  String? _validatePassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password is required';
    if (v.length < AppConstants.passwordMinLength) {
      return 'Password must be at least ${AppConstants.passwordMinLength} characters';
    }
    return null;
  }

  String? _validateName(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Name is required';
    if (v.length < 2) return 'Name must be at least 2 characters';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [scheme.primaryContainer, scheme.surface],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.task_alt, size: 56, color: scheme.primary),
                      const SizedBox(height: 12),
                      Text(
                        'Welcome to Task Manager',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Organize your day. Create tasks. Get more done.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TabBar(
                          controller: _tabController,
                          labelColor: scheme.onSurface,
                          indicatorColor: scheme.primary,
                          tabs: const [
                            Tab(text: 'Login'),
                            Tab(text: 'Sign Up'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (_error != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(_error!, style: TextStyle(color: scheme.error)),
                        ),
                      SizedBox(
                        height: 300,
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            // Login
                            Form(
                              key: _loginFormKey,
                              child: Column(
                                children: [
                                  TextFormField(
                                    controller: _loginEmailCtrl,
                                    decoration: const InputDecoration(labelText: 'Email'),
                                    keyboardType: TextInputType.emailAddress,
                                    validator: _validateEmail,
                                    enabled: !_isBusy,
                                  ),
                                  const SizedBox(height: 12),
                                  TextFormField(
                                    controller: _loginPasswordCtrl,
                                    decoration: const InputDecoration(labelText: 'Password'),
                                    obscureText: true,
                                    validator: _validatePassword,
                                    enabled: !_isBusy,
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton.icon(
                                      onPressed: _isBusy ? null : _onLogin,
                                      icon: _isBusy
                                          ? const SizedBox(
                                              width: 18,
                                              height: 18,
                                              child: CircularProgressIndicator(strokeWidth: 2),
                                            )
                                          : const Icon(Icons.login),
                                      label: Text(_isBusy ? 'Signing in...' : 'Login'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Sign Up
                            Form(
                              key: _signupFormKey,
                              child: Column(
                                children: [
                                  TextFormField(
                                    controller: _signupNameCtrl,
                                    decoration: const InputDecoration(labelText: 'Name'),
                                    validator: _validateName,
                                    enabled: !_isBusy,
                                  ),
                                  const SizedBox(height: 12),
                                  TextFormField(
                                    controller: _signupEmailCtrl,
                                    decoration: const InputDecoration(labelText: 'Email'),
                                    keyboardType: TextInputType.emailAddress,
                                    validator: _validateEmail,
                                    enabled: !_isBusy,
                                  ),
                                  const SizedBox(height: 12),
                                  TextFormField(
                                    controller: _signupPasswordCtrl,
                                    decoration: const InputDecoration(labelText: 'Password'),
                                    obscureText: true,
                                    validator: _validatePassword,
                                    enabled: !_isBusy,
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton.icon(
                                      onPressed: _isBusy ? null : _onSignup,
                                      icon: _isBusy
                                          ? const SizedBox(
                                              width: 18,
                                              height: 18,
                                              child: CircularProgressIndicator(strokeWidth: 2),
                                            )
                                          : const Icon(Icons.person_add),
                                      label: Text(_isBusy ? 'Creating account...' : 'Sign Up'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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
    );
  }
}
