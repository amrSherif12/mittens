import 'package:equatable/equatable.dart';

class UserInfo extends Equatable {
  final String phoneNumber;
  final String address;
  final String name;
  final String email;
  final String gender;

  const UserInfo({
    required this.phoneNumber,
    required this.address,
    required this.name,
    required this.email,
    required this.gender,
  });

  UserInfo copyWith({
    String? phoneNumber,
    String? address,
    String? name,
    String? email,
    String? gender,
  }) {
    return UserInfo(
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      name: name ?? this.name,
      email: email ?? this.email,
      gender: gender ?? this.gender,
    );
  }

  @override
  List<Object?> get props => [phoneNumber, address, name, email, gender];
}
