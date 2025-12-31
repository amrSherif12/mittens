import 'package:flutter/material.dart';
import 'package:mittens/features/profile/domain/entities/user_info.dart';
import 'package:mittens/features/profile/domain/usecases/update_user_info.dart';
import 'package:mittens/presentation/widgets/snack_bar_builder.dart';
import 'package:mittens/presentation/widgets/textfield_builder.dart';

import '../../../../core/app_theme.dart';

class UserInfoPage extends StatefulWidget {
  final UserInfo userInfo;
  final UpdateUserInfoUseCase updateUserInfoUseCase;

  const UserInfoPage({
    super.key,
    required this.userInfo,
    required this.updateUserInfoUseCase,
  });

  @override
  State<UserInfoPage> createState() => _UserInfoPageState();
}

class _UserInfoPageState extends State<UserInfoPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  late String gender;

  @override
  void initState() {
    gender = widget.userInfo.gender;
    nameController.text = widget.userInfo.name;
    phoneController.text = widget.userInfo.phoneNumber;
    addressController.text = widget.userInfo.address;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_rounded, color: Colors.grey[600]),
        ),
        title: Text('User Information', style: TextStyle(fontSize: 19)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextFieldBuilder(
              controller: nameController,
              label: 'Name',
              hint: '',
            ),
            const SizedBox(height: 15),
            TextFieldBuilder(
              controller: phoneController,
              label: 'Phone Number',
              hint: '',
            ),
            const SizedBox(height: 15),
            TextFieldBuilder(
              controller: addressController,
              label: 'Address',
              hint: '',
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: gender == "Male"
                          ? AppColors.midBlue
                          : Colors.white,
                      foregroundColor: gender == "Male"
                          ? Colors.white
                          : Colors.black,
                      side: const BorderSide(color: Colors.black45),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        gender = "Male";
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
                      backgroundColor: gender == "Female"
                          ? AppColors.midBlue
                          : Colors.white,
                      foregroundColor: gender == "Female"
                          ? Colors.white
                          : Colors.black,
                      side: const BorderSide(color: Colors.black45),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        gender = "Female";
                      });
                    },
                    child: const Text("Female"),
                  ),
                ),
              ],
            ),
            Spacer(),
            SafeArea(
              child: SizedBox(
                height: 45,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.midBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () async {
                    final result = await widget.updateUserInfoUseCase(
                      widget.userInfo.copyWith(
                        phoneNumber: phoneController.text,
                        address: addressController.text,
                        name: nameController.text,
                        gender: gender,
                      ),
                    );
                    result.fold(
                      (failure) {
                        snackBarBuilder(context, failure.message);
                      },
                      (_) {
                        snackBarBuilder(
                          context,
                          'Profile updated successfully',
                        );
                        Navigator.pop(context);
                      },
                    );
                  },
                  child: const Text(
                    "Save",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }
}
