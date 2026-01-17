import 'package:flutter/material.dart';
import '../theme/fb_theme.dart';
import '../utils/utils.dart';
import '../services/supabase_service.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _authService = SupabaseService();
  bool _isStepOne = true; // Step 1: Email, Step 2: New Password
  bool _isLoading = false;

  void _handleSendResetCode() async {
    if (_emailController.text.isEmpty || !_emailController.text.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email address')),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1)); // Mock network delay
    setState(() {
      _isLoading = false;
      _isStepOne = false;
    });
    if (mounted) Utils.showSuccess(context, 'Reset code sent to your email (Mock)!');
  }

  void _handleChangePassword() async {
    if (_newPasswordController.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password must be at least 6 characters')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      // In a real app, you'd use _authService.updateUser(...)
      await Future.delayed(const Duration(seconds: 1)); 
      if (mounted) {
        Utils.showSuccess(context, 'Password changed successfully!');
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Find Your Account', style: TextStyle(color: Colors.black, fontSize: 18)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _isStepOne ? "Enter your email" : "Create a new password",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              _isStepOne 
                ? "Enter your email address to find your account."
                : "Enter a strong password that you don't use elsewhere.",
              style: const TextStyle(color: FacebookTheme.fbDarkGrey),
            ),
            const SizedBox(height: 30),
            if (_isStepOne)
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  border: OutlineInputBorder(),
                ),
              )
            else
              TextFormField(
                controller: _newPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'New Password',
                  border: OutlineInputBorder(),
                ),
              ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isLoading ? null : (_isStepOne ? _handleSendResetCode : _handleChangePassword),
                style: ElevatedButton.styleFrom(
                  backgroundColor: FacebookTheme.fbBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: _isLoading 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(_isStepOne ? 'Continue' : 'Change Password'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
