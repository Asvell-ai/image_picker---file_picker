import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:practice_makes_perfect/feature/home/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(super.initialState);
  Future<void> pickImage() async {
    try {
      emit(HomeState(status: HomeStatus.loading)); 
      final result = await ImagePicker().pickImage(source: ImageSource.gallery);

      if (result != null) {
        emit(
          HomeState(
            status: HomeStatus.success,
            image: File(result.path),
            path: result.path,
          ),
        );
      } else {
        emit(HomeState(status: HomeStatus.initial)); 
      }
    } catch (e) {
      emit(HomeState(status: HomeStatus.error, errorMessage: e.toString()));
    }
  }
}
