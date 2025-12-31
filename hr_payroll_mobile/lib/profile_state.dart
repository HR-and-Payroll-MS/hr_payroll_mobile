import 'package:flutter/foundation.dart';

class ProfileState {
  static final ProfileState _instance = ProfileState._internal();

  factory ProfileState() {
    return _instance;
  }

  ProfileState._internal();

  final ValueNotifier<String?> profileImagePath = ValueNotifier<String?>(null);
  final ValueNotifier<String> fullName = ValueNotifier<String>("Pristia Andes");

  void updateProfileImage(String path) {
    profileImagePath.value = path;
  }

  void updateFullName(String name) {
    fullName.value = name;
  }
}
