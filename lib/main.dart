import 'package:flutter/material.dart';
// TODO: Uncomment import berikut setelah PostCubit dan PostState dibuat
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'cubit/post_cubit.dart';
// import 'cubit/post_state.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu Makanan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      // TODO: Setup BlocProvider dengan PostCubit yang sebenarnya
      // Untuk sekarang, BlocProvider ada di HomeScreen dengan DummyCubit
      // Nanti setelah PostCubit dan PostState dibuat, uncomment baris di bawah:
      //
      // home: BlocProvider(
      //   create: (context) => PostCubit(),
      //   child: const HomeScreen(),
      // ),
      home: const HomeScreen(),
    );
  }
}
