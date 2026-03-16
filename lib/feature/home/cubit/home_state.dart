import 'dart:io';

class HomeState {
  final String? errorMessage;
  final HomeStatus status;
  final File? image;
  final String? path;
  HomeState({
    this.errorMessage = "",
    required this.status,
    this.image,
    this.path,
  });
}

enum HomeStatus { initial, loading, success, error }
