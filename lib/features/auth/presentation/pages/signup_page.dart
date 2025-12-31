import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/features/auth/presentation/cubits/signup_cubit.dart';
import 'package:mittens/presentation/widgets/placeholders/loading_widget.dart';

import '../../../../core/app_theme.dart';
import '../../../../presentation/widgets/snack_bar_builder.dart';
import '../../../../presentation/widgets/textfield_builder.dart';
import '../../../profile/presentation/cubits/profile_entry_cubit.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController emailCont = TextEditingController();
  final TextEditingController passwordCont = TextEditingController();
  final TextEditingController confirmPasswordCont = TextEditingController();
  String selectedGender = 'Male';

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
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Welcome to Mittens\nCreate your account",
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
                      const SizedBox(height: 20),
                      ObscureTextFieldBuilder(
                        controller: confirmPasswordCont,
                        label: 'Confirm Password',
                        hint: "Confirm your password",
                      ),
                      const SizedBox(height: 20),

                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: selectedGender == "Male"
                                    ? AppColors.midBlue
                                    : Colors.white,
                                foregroundColor: selectedGender == "Male"
                                    ? Colors.white
                                    : Colors.black,
                                side: const BorderSide(color: Colors.black45),

                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  selectedGender = "Male";
                                });
                              },
                              child: const Text("Male"),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: selectedGender == "Female"
                                    ? AppColors.midBlue
                                    : Colors.white,
                                foregroundColor: selectedGender == "Female"
                                    ? Colors.white
                                    : Colors.black,
                                side: const BorderSide(color: Colors.black45),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  selectedGender = "Female";
                                });
                              },
                              child: const Text("Female"),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: BlocConsumer<SignupCubit, SignupState>(
                          listener: (context, state) {
                            if (state is SignupError)
                              snackBarBuilder(context, state.message);
                            if (state is SignupSuccess) {
                              snackBarBuilder(
                                context,
                                'Account created successfully',
                              );
                              BlocProvider.of<ProfileEntryCubit>(context).openProfile();
                            }
                          },
                          builder: (context, state) {
                            if (state is SignupLoading) {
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
                                  BlocProvider.of<SignupCubit>(context).signup(
                                    emailCont.text,
                                    passwordCont.text,
                                    confirmPasswordCont.text,
                                    selectedGender,
                                  );
                                },
                                child: const Text(
                                  "Sign Up",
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
                            ).openLogin();
                          },
                          child: const Text(
                            "Have an account? Login",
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
    confirmPasswordCont.dispose();
    super.dispose();
  }
}
