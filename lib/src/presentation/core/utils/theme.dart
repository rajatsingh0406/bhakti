import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTheme {
  static const Color saffron = Color(0xFFFF9933);

  static const _pageTransitionsTheme = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: ZoomPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
    },
  );

  /// Light style
  static final ThemeData light = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColor.primary,
    scaffoldBackgroundColor: AppColor.primary,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColor.saffron,
      foregroundColor: AppColor.white,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColor.white),
      titleTextStyle: TextStyle(
        color: AppColor.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'Hind',
      ),
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    colorScheme: ColorScheme.light(
      primary: AppColor.saffron,
      secondary: AppColor.saffron,
      onPrimary: AppColor.white,
      onSecondary: AppColor.white,
      background: AppColor.white,
      onBackground: AppColor.black,
      surface: AppColor.white,
      onSurface: AppColor.black,
      error: AppColor.red,
      onError: AppColor.white,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColor.saffron,
      unselectedItemColor: AppColor.grey,
      backgroundColor: AppColor.white,
    ),
    iconTheme: IconThemeData(color: AppColor.saffron),
    dividerColor: AppColor.saffron.withOpacity(0.3),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: MaterialStateProperty.all(
          TextStyle(
            fontFamily: 'Hind',
            fontWeight: FontWeight.w500,
            color: AppColor.saffron,
            fontSize: 16.0,
          ),
        ),
        foregroundColor: MaterialStateProperty.all(AppColor.saffron),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColor.saffron,
      foregroundColor: AppColor.white,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: AppColor.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      textStyle: TextStyle(color: AppColor.saffron),
    ),
    pageTransitionsTheme: _pageTransitionsTheme,
    fontFamily: 'Hind',
  );

  /// Dark style
  static final ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xff202125),
    highlightColor: const Color(0xff424242),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xff2A2B2F),
      foregroundColor: Color(0xff2A2B2F),
      systemOverlayStyle: SystemUiOverlayStyle.light,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: Color(0xff4368FF),
      unselectedItemColor: Color(0xffE0E0E0),
      backgroundColor: Color(0xff202125),
    ),
    disabledColor: const Color(0xff343539),
    pageTransitionsTheme: _pageTransitionsTheme,
    fontFamily: 'Hind',
    iconTheme: const IconThemeData(color: Color(0xffE0E0E0)),
    popupMenuTheme: PopupMenuThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
    colorScheme: const ColorScheme.dark().copyWith(
      primary: AppColor.accentColor,
      error: const Color(0xffCA1D08),
    ),
    dividerColor: const Color(0xff616161),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: MaterialStateProperty.all(
          const TextStyle(
            fontFamily: 'Hind',
            fontWeight: FontWeight.w400,
            color: Color(0xff4368FF),
            fontSize: 14.0,
          ),
        ),
      ),
    ),
  );
}
