import 'package:equatable/equatable.dart';
import 'package:mittens/features/profile/domain/entities/user_info.dart';

class UserInfoModel extends Equatable {
  final String phoneNumber;
  final String address;
  final String name;
  final String email;
  final String gender;

  const UserInfoModel({
    required this.phoneNumber,
    required this.address,
    required this.name,
    required this.email,
    required this.gender,
  });

  UserInfo toEntity() {
    return UserInfo(
      phoneNumber: phoneNumber,
      address: address,
      name: name,
      email: email,
      gender: gender,
    );
  }

  factory UserInfoModel.fromEntity(UserInfo userInfo) {
    return UserInfoModel(
      phoneNumber: userInfo.phoneNumber,
      address: userInfo.address,
      name: userInfo.name,
      email: userInfo.email,
      gender: userInfo.gender,
    );
  }

  factory UserInfoModel.fromJson(Map<String, dynamic> json) {
    return UserInfoModel(
      phoneNumber: json['phoneNumber'] ?? '',
      address: json['address'] ?? '',
      name: json['name'] ?? '',
      email: json['email'],
      gender: json['gender'] ?? 'male',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phoneNumber': phoneNumber,
      'address': address,
      'name': name,
      'gender': gender,
    };
  }

  @override
  List<Object?> get props => [phoneNumber, address, name, email, gender];
}
