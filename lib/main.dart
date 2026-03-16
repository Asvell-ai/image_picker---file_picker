import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice_makes_perfect/feature/home/cubit/file_picker_cubit.dart';
import 'package:practice_makes_perfect/feature/home/cubit/file_picker_state.dart';
import 'package:practice_makes_perfect/feature/home/cubit/home_cubit.dart';
import 'package:practice_makes_perfect/feature/home/cubit/home_state.dart';
import 'package:practice_makes_perfect/feature/home/screens/home_screens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeCubit(HomeState(status: HomeStatus.initial)),
        ),
        BlocProvider(
          create: (context) =>
              FilePickerCubit(FilePickerState(status: FileStatus.initial)),
        ),
      ],
      child: const MaterialApp(
        home: HomeScreens(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
