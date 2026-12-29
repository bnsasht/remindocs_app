import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remindocs_app/constants/app_colors.dart';
import 'package:remindocs_app/pages/dashboard_page.dart';
import 'package:remindocs_app/pages/signup_page.dart';
import 'package:remindocs_app/widgets/my_button_widget.dart';
import 'package:remindocs_app/widgets/my_textformfield_widget.dart';
import 'package:remindocs_app/models/login_model.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final gap = const SizedBox(height: 16);

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // runs when the Log in button is pressed
  void _login() {
    if (!_formKey.currentState!.validate()) return;

    final LoginModel loginModel = LoginModel(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (loginModel.authenticate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login successful')),
      );
      //backend todo
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const DashboardPage()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid email or password')),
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
          //top part, logo, name and tagline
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
                      Text(
                        'Remindocs',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Never miss a due.\nNever miss a renewal.',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
          ),

          //bottom part, white card with the form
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
                      Text(
                        'Welcome back',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 24),

                      //email
                      MyTextFormFiledWidget(
                        controller: _emailController,
                        labelText: 'Email address',
                        hintText: 'you@example.com',
                        errorText: 'Please enter your email',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      gap,

                      //password
                      MyTextFormFiledWidget(
                        controller: _passwordController,
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        errorText: 'Please enter your password',
                        isObscure: true,
                      ),
                      const SizedBox(height: 14),

                      //forgot password
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () {
                            //todo for forgot password thing
                          },
                          child: Text(
                            'Forgot password?',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      //login button
                      MyButtonWidget(text: 'Log in', onPressed: _login),
                      const SizedBox(height: 24),

                      //sign up link
                      Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'New to Remindocs? ',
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
                                    builder: (context) => const SignUpPage(),
                                  ),
                                );
                              },
                              child: Text(
                                'Sign up',
                                style: Theme.of(context).textTheme.labelMedium,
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