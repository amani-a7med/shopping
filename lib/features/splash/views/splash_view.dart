import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shoping_app/core/helper/my_navigator.dart';
import 'package:shoping_app/core/utils/app_assets.dart';
import 'package:shoping_app/features/splash/manager/cubit/onboarding/onboarding_cubit.dart';
import 'package:shoping_app/features/splash/views/onboarding_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  _SplashViewState createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      MyNavigator.goTo(
        screen: BlocProvider(
          create: (context) => OnboardingCubit(),
          child: const OnBoardingview(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SvgPicture.asset(AppAssets.logo, width: 274, height: 100),
      ),
    );
  }
}
