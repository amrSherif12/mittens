import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/core/routes.dart';
import 'package:mittens/features/favourites/presentation/cubits/favourites_cubit.dart';
import 'package:mittens/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:mittens/features/profile/presentation/cubits/profile_entry_cubit.dart';
import 'package:mittens/features/profile/presentation/pages/user_info_page.dart';
import 'package:mittens/features/profile/presentation/widgets/profile_item.dart';
import 'package:mittens/presentation/widgets/placeholders/custom_error_widget.dart';
import 'package:mittens/presentation/widgets/placeholders/loading_widget.dart';
import 'package:mittens/presentation/widgets/snack_bar_builder.dart';

import '../../../../core/di.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    BlocProvider.of<ProfileCubit>(context).getUserInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state is ProfileLoaded) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text('Profile', style: TextStyle(fontSize: 25)),
              Padding(
                padding: const EdgeInsets.all(22),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(state.userInfo.email, style: TextStyle(fontSize: 14)),
                    const SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('EN | ', style: TextStyle(fontSize: 16)),
                        Icon(Icons.language_rounded, color: Colors.grey[600]),
                      ],
                    ),
                  ],
                ),
              ),
              Divider(
                indent: 22,
                endIndent: 22,
                color: Colors.grey[400],
                thickness: .5,
                height: 0,
              ),
              const SizedBox(height: 20),
              ProfileItem(
                title: 'Orders',
                onClick: () => Navigator.pushNamed(context, Routes.orders),
              ),
              ProfileItem(
                title: 'User Information',
                onClick: () => Navigator.pushNamed(
                  context,
                  Routes.userInformation,
                  arguments: UserInfoPage(
                    userInfo: state.userInfo,
                    updateUserInfoUseCase: sl(),
                  ),
                ),
              ),
              ProfileItem(
                title: 'Logout',
                onClick: () {
                  BlocProvider.of<ProfileCubit>(context).logout();
                  snackBarBuilder(context, 'Logged out successfully');
                  BlocProvider.of<ProfileEntryCubit>(context).openLogin();
                  BlocProvider.of<FavouritesCubit>(context).emptyFavourites();
                },
              ),
            ],
          );
        } else if (state is ProfileError) {
          return CustomErrorWidget(
            errorString: state.message,
            onRetry: () => BlocProvider.of<ProfileCubit>(context).getUserInfo(),
          );
        } else {
          return LoadingWidget();
        }
      },
    );
  }
}
