import 'package:flutter/material.dart';
import 'package:thibaudbdx_flutter/constants/update_customer.dart';
import 'package:thibaudbdx_flutter/features/auth/presentation/signin.dart';
import 'package:thibaudbdx_flutter/helpers/di.dart';
import 'package:thibaudbdx_flutter/helpers/helper_methods.dart';
import 'package:thibaudbdx_flutter/navigation_screen.dart';
import 'package:thibaudbdx_flutter/splash_screen.dart';

final class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  bool _isLoading = true;

  @override
  void initState() {
    loadInitialData();
    super.initState();
  }

  loadInitialData() async {
    _isLoading = true;
    //AutoAppUpdateUtil.instance.checkAppUpdate();
    await setInitValue();

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const SplashScreen();
    } else {
      // return ChangeLanguageScreen();

      return appData.read(kKeyAccessToken) != null
          ? BottomNavBar()
          : SigninScreen();
    }
  }
}
