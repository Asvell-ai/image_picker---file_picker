import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice_makes_perfect/feature/home/cubit/file_picker_cubit.dart';
import 'package:practice_makes_perfect/feature/home/cubit/file_picker_state.dart';
import 'package:practice_makes_perfect/feature/home/cubit/home_cubit.dart';
import 'package:practice_makes_perfect/feature/home/cubit/home_state.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state.status == HomeStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Failed to pick image")),
            );
          }
        },
        builder: (context, state) {
          if (state.status == HomeStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (state.image != null) Image.file(state.image!),
              Center(
                child: TextButton(
                  onPressed: () => context.read<HomeCubit>().pickImage(),
                  child: const Text("Pick Image"),
                ),
              ),
              BlocBuilder<FilePickerCubit, FilePickerState>(
                builder: (context, state) {
                  if (state.status == FileStatus.error) {
                    return Text("error ${state.errorMessage}");
                  }
                  return TextButton(
                    onPressed: () {
                      context.read<FilePickerCubit>().pickFile();
                    },
                    child: Text(
                      state.fileName != null
                          ? "Picked: ${state.fileName}"
                          : "No file selected",
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
