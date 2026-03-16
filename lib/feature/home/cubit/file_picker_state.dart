class FilePickerState {
  final String? path;
  final FileStatus status;
  final String? errorMessage;
  final String? fileName;
  FilePickerState({
    this.path = "",
    required this.status,
    this.errorMessage,
    this.fileName,
  });
}

enum FileStatus { initial, loading, success, error }
