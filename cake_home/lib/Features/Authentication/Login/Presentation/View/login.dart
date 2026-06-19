import 'package:cake_home/Features/Authentication/Login/Domain/Entity/login_model.dart';
import 'package:cake_home/Features/Authentication/Login/Presentation/Controller/controller_disposer.dart';
import 'package:cake_home/Features/Authentication/Login/Presentation/Controller/state_controller.dart';
import 'package:cake_home/Shared/custom_text_Field.dart';
import 'package:cake_home/Shared/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = ref.watch(emailControllerDisposer);
    final passwordController = ref.watch(passwordControllerDisposer);
    displayLoginMessage(ref, context);
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Welcome Back 👋",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text("Login to continue"),
                      const SizedBox(height: 30),
                      CustomTextField(
                        hint: "Email",
                        controller: emailController,
                      ),
                      const SizedBox(height: 15),
                      CustomTextField(
                        hint: "Password",
                        isPassword: true,
                        controller: passwordController,
                      ),
                      const SizedBox(height: 20),
                      PrimaryButton(
                        text: "Login",
                        onPressed: () async {
                          final dataModel = LoginModel(
                            email: emailController.text,
                            password: passwordController.text.trim(),
                          );
                          await ref
                              .read(LoginServiceProvider.notifier)
                              .loginCrediential(dataModel);
                        },
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don't have an account? "),
                          GestureDetector(
                            onTap: () {
                              context.go('/signup');
                            },
                            child: const Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> displayLoginMessage(
    WidgetRef referance,
    BuildContext context,
  ) async {
    referance.listen(LoginServiceProvider, (prev, next) {
      next.whenOrNull(
        data: (data) {
          if (data != null) {
            if (data.message.toLowerCase() == 'success') {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(data.message)));
              context.pushReplacement('/cart');
            }
          }
        },
        error: (err, _) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(err.toString())));
        },
        loading: () {
          CircularProgressIndicator();
        },
      );
    });
  }
}
