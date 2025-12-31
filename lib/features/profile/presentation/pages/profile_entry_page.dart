import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/features/auth/presentation/cubits/login_cubit.dart';
import 'package:mittens/features/auth/presentation/cubits/signup_cubit.dart';
import 'package:mittens/features/auth/presentation/pages/login_page.dart';
import 'package:mittens/features/auth/presentation/pages/signup_page.dart';
import 'package:mittens/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:mittens/features/profile/presentation/cubits/profile_entry_cubit.dart';
import 'package:mittens/features/profile/presentation/pages/profile_page.dart';

import '../../../../core/di.dart';

class ProfileEntryPage extends StatefulWidget {
  const ProfileEntryPage({super.key});

  @override
  State<ProfileEntryPage> createState() => _ProfileEntryPageState();
}

class _ProfileEntryPageState extends State<ProfileEntryPage> {
  @override
  void initState() {
    BlocProvider.of<ProfileEntryCubit>(context).getPage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileEntryCubit, ProfileEntryState>(
      builder: (context, state) {
        if (state is ProfileEntryProfile) {
          return BlocProvider(
            create: (context) => ProfileCubit(
              updateUserInfoUseCase: sl(),
              userInfoRepository: sl(),
              authRepository: sl(),
            ),
            child: ProfilePage(),
          );
        } else if (state is ProfileEntrySignup) {
          return BlocProvider(
            create: (context) => SignupCubit(signupUseCase: sl()),
            child: SignupPage(),
          );
        } else {
          return BlocProvider(
            create: (context) => LoginCubit(loginUseCase: sl()),
            child: LoginPage(),
          );
        }
      },
    );
  }
}
