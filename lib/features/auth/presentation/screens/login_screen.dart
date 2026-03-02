import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_store_app/core/constants/app_constants.dart';
import 'package:mini_store_app/core/routes/app_router.dart';
import 'package:mini_store_app/core/theme/app_theme.dart';
import 'package:mini_store_app/core/utils/extensions.dart';
import 'package:mini_store_app/features/auth/presentation/providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  late Country _selectedCountry;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _selectedCountry = AppCountries.getDefaultCountry();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _handleEmailLogin() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى ملء جميع الحقول')),
      );
      return;
    }

    final notifier = ref.read(authStateProvider.notifier);
    try {
      await notifier.loginWithEmail(
        _emailController.text,
        _passwordController.text,
      );
      
      if (mounted && context.mounted) {
        context.go(AppRoutes.home);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ: ${e.toString()}')),
        );
      }
    }
  }

  void _handlePhoneLogin() async {
    if (_phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال رقم الهاتف')),
      );
      return;
    }

    final notifier = ref.read(authStateProvider.notifier);
    try {
      final fullPhoneNumber = _selectedCountry.phonePrefix + _phoneController.text;
      await notifier.sendOtp(fullPhoneNumber);
      
      if (mounted && context.mounted) {
        context.push(
          '/login/otp',
          extra: fullPhoneNumber,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل الدخول'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: AppTheme.primaryColor,
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Icon(
                  Icons.shopping_bag_outlined,
                  size: 80,
                  color: Colors.white.withOpacity(0.2),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Tab Bar
                  TabBar(
                    controller: _tabController,
                    labelColor: AppTheme.primaryColor,
                    unselectedLabelColor: AppTheme.textSecondaryColor,
                    indicatorColor: AppTheme.primaryColor,
                    tabs: const [
                      Tab(text: 'البريد الإلكتروني'),
                      Tab(text: 'رقم الجوال'),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Tab View
                  SizedBox(
                    height: 320,
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        // Email Tab
                        _buildEmailTab(authState),

                        // Phone Tab
                        _buildPhoneTab(authState),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmailTab(AsyncValue authState) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: 'البريد الإلكتروني',
                prefixIcon: const Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'كلمة المرور',
                prefixIcon: const Icon(Icons.lock_outlined),
              ),
            ),
          ],
        ),
        SizedBox(
          width: double.infinity,
          child: authState.isLoading
              ? const ElevatedButton(
                  onPressed: null,
                  child: SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : ElevatedButton(
                  onPressed: _handleEmailLogin,
                  child: const Text('دخول'),
                ),
        ),
      ],
    );
  }

  Widget _buildPhoneTab(AsyncValue authState) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            // Country Dropdown
            DropdownButtonFormField<Country>(
              value: _selectedCountry,
              items: AppCountries.countries.map((country) {
                return DropdownMenuItem(
                  value: country,
                  child: Text('${country.name} ${country.phonePrefix}'),
                );
              }).toList(),
              onChanged: (country) {
                if (country != null) {
                  setState(() => _selectedCountry = country);
                }
              },
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.public_outlined),
              ),
            ),
            const SizedBox(height: 16),

            // Phone Input
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: 'رقم الجوال',
                prefixIcon: const Icon(Icons.phone_outlined),
                prefix: Text('${_selectedCountry.phonePrefix} '),
              ),
            ),
          ],
        ),
        SizedBox(
          width: double.infinity,
          child: authState.isLoading
              ? const ElevatedButton(
                  onPressed: null,
                  child: SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : ElevatedButton(
                  onPressed: _handlePhoneLogin,
                  child: const Text('إرسال الكود'),
                ),
        ),
      ],
    );
  }
}
