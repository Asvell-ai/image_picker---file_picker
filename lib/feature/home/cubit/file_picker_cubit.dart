import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:practice_makes_perfect/feature/home/cubit/file_picker_state.dart';

class FilePickerCubit extends Cubit<FilePickerState> {
  FilePickerCubit(super.initialState);

  Future<void> pickFile() async {
    try {
      emit(FilePickerState(status: FileStatus.loading));
      final FilePickerResult? result = await FilePicker.platform.pickFiles();
      if (result != null) {
        final PlatformFile file = result.files.single;
        emit(
          FilePickerState(
            path: file.path,
            fileName: file.name,
            status: FileStatus.success,
          ),
        );
      }
    } catch (e) {
      emit(
        FilePickerState(status: FileStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
