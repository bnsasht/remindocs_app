import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remindocs_app/constants/app_colors.dart';
import 'package:remindocs_app/pages/dashboard_page.dart';
import 'package:remindocs_app/pages/login_page.dart';
import 'package:remindocs_app/widgets/my_button_widget.dart';
import 'package:remindocs_app/widgets/my_textformfield_widget.dart';
import 'package:remindocs_app/models/signup_model.dart';

class SignUpPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final gap = const SizedBox(height: 16);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // runs when the Create an account button is pressed
  void _signUp() {
    if (!_formKey.currentState!.validate()) return;

    final SignupModel signUpModel = SignupModel(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (signUpModel.register()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created successfully')),
      );
      //backend todo
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const DashboardPage()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email and a password of 8+ characters'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // top part, logo, name and tagline
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset('assets/images/logo.png', width: 36),
                      const SizedBox(width: 10),
                      const Text(
                        'Remindocs',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Never miss a due.\nNever miss a renewal.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.darkNavy,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // bottom part, white card with the form
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Create your account',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: AppColors.darkNavy,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // name
                     MyTextFormFiledWidget(
                      controller: _nameController,
                      labelText: 'Your name',
                      hintText: 'First and last name',
                      errorText: 'Please enter your name',
                      keyboardType: TextInputType.name,
                     ),
                      gap,

                      // email
                      MyTextFormFiledWidget(
                        controller: _emailController,
                        labelText: 'Email address',
                        hintText: 'you@example.com',
                        errorText: 'Please enter your email',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      gap,

                      // password
                      MyTextFormFiledWidget(
                        controller: _passwordController,
                        labelText: 'Password',
                        hintText: 'Create a password',
                        errorText: 'Please create a password',
                        isObscure: true,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Use at least 8 characters.',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.greyText,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // create account button
                      MyButtonWidget(
                        text: 'Create an account',
                        onPressed: _signUp,
                      ),
                      const SizedBox(height: 24),

                      // log in link
                      Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Already have an account? ',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.greyText,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const LoginPage(),
                                  ),
                                );
                              },
                              child: const Text(
                                'Log in',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryBlue,
                                ),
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
        ],
      ),
    );
  }
}