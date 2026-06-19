import 'package:cake_home/Core/Utils/form_field_validator.dart';
import 'package:cake_home/Features/Authentication/Signup/Domain/Entities/signup_model.dart';
import 'package:cake_home/Features/Authentication/Signup/Presentation/Controller/sign_up_controller.dart';
import 'package:cake_home/Features/Authentication/Signup/Presentation/Controller/text_controller_disposer.dart';
import 'package:cake_home/Shared/custom_text_Field.dart';
import 'package:cake_home/Shared/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SignupScreen extends ConsumerWidget {
  SignupScreen({super.key});
  // form key
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    displayMessage(ref, context);
    final nameController = ref.watch(nameControllerProvider);
    final emailController = ref.watch(emailControllerProvider);
    final phoneController = ref.watch(phoneControllerProvider);
    final passwordController = ref.watch(passwordControllerProvider);
    final confirmPasswordController = ref.watch(
      confirmPassswordControllerProvider,
    );
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Create Account ",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 30),
                    CustomTextField(
                      hint: "Full Name",
                      controller: nameController,
                      validator: (value) => Validator.validateTextField(value),
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hint: "Email",
                      controller: emailController,
                      validator: (value) => Validator.validateEmail(value),
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hint: "Contact",
                      controller: phoneController,
                      validator: (value) => Validator.validatePhone(value),
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      hint: "Password",
                      isPassword: true,
                      controller: passwordController,
                      validator: (value) => Validator.validatePassword(value),
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      hint: "confirm password",
                      isPassword: true,
                      controller: confirmPasswordController,
                      validator: (value) =>
                          Validator.confirmPass(value, passwordController.text),
                    ),
                    const SizedBox(height: 20),
                    Consumer(
                      builder: (context, ref, child) {
                        return PrimaryButton(
                          text: "Sign Up",
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              try {
                                final model = SignupModel(
                                  name: nameController.text,
                                  email: emailController.text,
                                  phone: phoneController.text,
                                  password: passwordController.text.trim(),
                                  confirmPassword: passwordController.text
                                      .trim(),
                                );
                                await ref
                                    .read(authServiceProvider.notifier)
                                    .signUp(model);
                              } catch (e) {
                                print(e);
                              }
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Fill all fields"),
                                ),
                              );
                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: const Text("Already have an account? "),
                        ),
                        Flexible(
                          child: GestureDetector(
                            onTap: () {
                              context.go('/login');
                            },
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  //event driven architecture means you trigger event and ui reacts it.
  void displayMessage(WidgetRef referance, BuildContext context) {
    referance.listen(authServiceProvider, (prev, next) {
      next.whenOrNull(
        data: (data) {
          if (data != null) {
            if (data.message == 'Success') {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(data.message)));
              context.go('/login');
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
