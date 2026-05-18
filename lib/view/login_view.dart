import 'package:digital_business_card/enums/view_state.dart';
import 'package:digital_business_card/helpers/extensions.dart';
import 'package:digital_business_card/provider/login_provider.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:digital_business_card/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import '../helpers/common_textfield.dart';
import '../helpers/shared_pref.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return BaseView<LoginProvider>(
      onModelReady: (provider){

      },
      builder: (context, provider, _) => Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 100),
                Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B), // Dark slate from your list view
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Login to manage your digital cards",
                  style: TextStyle(fontSize: 16, color: Color(0xFF64748B)),
                ),
                const SizedBox(height: 48),

                _buildLabel("Email Address"),
                CommonTextField(
                  controller: emailController,
                  hintText: "example@mail.com",
                  prefix: Padding(
                    padding: EdgeInsets.only(left: 12, right: 4),
                    child: Icon(
                      Icons.mail_outline,
                      size: 20,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    } else if (!value.isValidEmail) {
                      return 'Please enter your valid email';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                _buildLabel("Password"),
                CommonTextField(
                  controller: passwordController,
                  hintText: "••••••••",
                  obscureText: !isPasswordVisible,
                  prefix: Padding(
                    padding: EdgeInsets.only(left: 12, right: 4),
                    child: Icon(
                      Icons.lock_outlined,
                      size: 20,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                  suffix: IconButton(
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      size: 20,
                      color: Color(0xFF64748B),
                    ),
                    onPressed: () =>
                        setState(() => isPasswordVisible = !isPasswordVisible),
                  ),
                ),

                const SizedBox(height: 32),

                PrimaryButton(
                  title: 'Login',
                  width: MediaQuery.of(context).size.width,
                  isLoading: provider.state == ViewState.busy,
                  onClick: () async {
                    if (formKey.currentState!.validate()) {
                      context.hideKeyboard();
                      await provider.loginWithEmail(
                        context,
                        emailController.text.trim(),
                        passwordController.text.trim(),
                      );
                    }
                  },
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF374151),
        ),
      ),
    );
  }
}
