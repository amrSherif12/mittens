import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/core/app_theme.dart';
import 'package:mittens/features/profile/presentation/cubits/profile_entry_cubit.dart';
import 'package:mittens/presentation/widgets/placeholders/loading_widget.dart';
import 'package:mittens/presentation/widgets/textfield_builder.dart';

import '../../../../presentation/widgets/snack_bar_builder.dart';
import '../cubits/login_cubit.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailCont = TextEditingController();

  final TextEditingController passwordCont = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 45),
                      const Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "You must login into \nyour account to continue",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                      const SizedBox(height: 45),
                      TextFieldBuilder(
                        controller: emailCont,
                        label: 'Email',
                        hint: 'Enter your email',
                      ),
                      const SizedBox(height: 20),
                      ObscureTextFieldBuilder(
                        controller: passwordCont,
                        label: 'Password',
                        hint: "Enter your password",
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: BlocConsumer<LoginCubit, LoginState>(
                          listener: (context, state) {
                            if (state is LoginError) {
                              snackBarBuilder(context, state.message);
                            }
                            if (state is LoginSuccess) {
                              snackBarBuilder(
                                context,
                                'Logged in successfully',
                              );
                              BlocProvider.of<ProfileEntryCubit>(context).openProfile();
                            }
                          },
                          builder: (context, state) {
                            if (state is LoginLoading) {
                              return LoadingWidget();
                            } else {
                              return ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.midBlue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                onPressed: () {
                                  BlocProvider.of<LoginCubit>(
                                    context,
                                  ).login(emailCont.text, passwordCont.text);
                                },
                                child: const Text(
                                  "Login",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                      const Spacer(),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            BlocProvider.of<ProfileEntryCubit>(
                              context,
                            ).openSignup();
                          },
                          child: const Text(
                            "Don't have an account? Register",
                            style: TextStyle(fontSize: 14, color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    emailCont.dispose();
    passwordCont.dispose();
    super.dispose();
  }
}
