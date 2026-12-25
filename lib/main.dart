import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:online_grocery_app/feature/auth/register/presentation/bloc/signup_bloc.dart';
import 'package:online_grocery_app/feature/auth/register/presentation/repo/register_repo.dart';

import 'package:online_grocery_app/feature/auth/login/presentation/bloc/login_bloc.dart';

import 'package:online_grocery_app/feature/splash/splash_screen.dart';

import 'feature/auth/login/repo/login_repo.dart';
import 'feature/home_screen/presentation/screen/home_screen.dart';
import 'feature/product/presentation/customize_screen.dart';
import 'feature/product/presentation/screens/product1.dart';

void main() {
  runApp(DevicePreview(enabled: true, builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<RegisterBloc>(
          create: (context) => RegisterBloc(RegisterRepo()),
        ),

        BlocProvider<LoginBloc>(create: (context) => LoginBloc(LoginRepo())),
      ],
      child: MaterialApp(
        title: 'Online Grocery App',
        debugShowCheckedModeBanner: false,

        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),

        home: HomeScreen(),
      ),
    );
  }
}
