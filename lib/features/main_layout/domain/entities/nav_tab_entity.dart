import 'package:equatable/equatable.dart';

class NavTabEntity extends Equatable {
  final String label;
  final String iconPath;

  const NavTabEntity({required this.label, required this.iconPath});

  @override
  List<Object?> get props => [label, iconPath];
}
