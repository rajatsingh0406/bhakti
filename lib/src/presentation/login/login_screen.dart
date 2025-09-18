import 'package:bhakti_bhav/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // _authController = Get.find<AuthController>();
  }

  @override
  Widget build(BuildContext context) {
    // final _authController = Get.find<AuthController>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 20.sp),
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [Text(AppLocalizations.of(context)!.welcomeText)],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Don't dispose controllers here as they're managed by AuthController
    super.dispose();
  }
}
