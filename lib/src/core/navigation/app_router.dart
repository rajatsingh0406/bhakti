/*
import 'dart:convert';

import 'package:go_router/go_router.dart';

import '../../../features/account_setting/account_setting.dart';
import '../../../features/graph/view/graph_screen.dart';
import '../../../features/landing/helper/landing_screen_helper.dart';
import '../../../features/landing/view/screen/landing_screen.dart';
import '../../../features/language/view/language_screen.dart';
import '../../../features/network_error/view/network_error_screen.dart';
import '../../../features/news/model/news_model.dart';
import '../../../features/news/news_summary_screen.dart';
import '../../../features/news/webview.dart';
import '../../../features/no_internet/view/screen/no_internet_screen.dart';
import '../../../features/notification/presentation/notification_screen.dart';
import '../../../features/profile/view/profile_screen.dart';
import '../../../features/splash/view/splash_screen.dart';
import '../../../features/support/presentation/support_screen.dart';
import '../../../features/watchlist/view/my_watchlist_screen.dart';
import '../../../features/watchlist/view/update_my_watchlist_screen.dart';
import '../analytics/analytics_service.dart';
import '../analytics/observer/analytics_observer.dart';
import '../network_connectivity_helper/network_connectivity_helper.dart';
import 'constants/app_routes_constants.dart';
import 'helper/router_enum.dart';

/// -------------- App Router --------------------------
/// Configures the app's navigation using GoRouter, defining routes and handling
/// network-based redirects. Integrates analytics for tracking navigation events.

class AppRouter {
  static final AppRouter _singleton = AppRouter._internal();

  factory AppRouter() {
    return _singleton;
  }

  AppRouter._internal() {
    // // Initialize observer with the analytics provider
    //
    // if (analyticsService != null) {
    //   analyticsObserver = AnalyticsObserver(analyticsService);
    // }
  }

  final GoRouter goRouter = GoRouter(
    observers: [AnalyticsObserver(AnalyticsService())],
    initialLocation: '/',
    onException: (context, state, router) => router.go('/'),
    routes: [
      /// Core Routes
      GoRoute(
        path: '/',
        builder: (context, state) =>
            const LandingScreen(initialNavBarItems: NavBarItems.HOME),
      ),

      GoRoute(
        path: '/${AppRoutes.home}',
        builder: (context, state) =>
            const LandingScreen(initialNavBarItems: NavBarItems.HOME),
      ),
      GoRoute(
        path: '/${AppRoutes.searchPrices}',
        builder: (context, state) =>
            const LandingScreen(initialNavBarItems: NavBarItems.PRICES),
      ),
      GoRoute(
        path: '/${AppRoutes.allNews}',
        builder: (context, state) =>
            const LandingScreen(initialNavBarItems: NavBarItems.NEWS),
      ),

      /// Error Routes
      GoRoute(
        path: '/${AppRoutes.networkError}',
        builder: (context, state) => const NetworkErrorScreen(),
      ),
      GoRoute(
        path: '/${AppRoutes.noInternet}',
        builder: (context, state) => const NoInternetScreen(),
      ),

      GoRoute(
        path: '/${AppRoutes.language}',
        builder: (context, state) => const LanguageScreen(),
      ),

      /// Feature Routes
      GoRoute(
        path: '/${AppRoutes.prices}/:crop/:variety/:state/:district/:apmc',
        builder: (context, state) => GraphScreen(
          apmcId: state.pathParameters['apmc'] ?? '',
          stateId: state.pathParameters['state'] ?? '',
          districtId: state.pathParameters['district'] ?? '',
          cropId: state.pathParameters['crop'] ?? '',
          varietyId: state.pathParameters['variety'] ?? '',
        ),
      ),
      GoRoute(
        path: '/${AppRoutes.newsSummary}/:param',
        builder: (context, state) {
          final param = state.pathParameters['param']!;
          final fromKW =
              state.uri.queryParameters['fromKW']?.toLowerCase() == 'true';

          try {
            // Try parsing as ID
            final id = int.tryParse(param);
            if (id != null) {
              return NewsSummaryScreen(
                recordId: id,
              );
            }
            // Try parsing as model
            final decodedNews = Uri.decodeComponent(Uri.encodeComponent(param));
            final decodedData = jsonDecode(decodedNews);
            final newsModel = NewsModel.fromJson(decodedData);
            return NewsSummaryScreen(model: newsModel, fromKW: fromKW);
          } catch (e) {
            return const SplashScreen(); // Fallback on error
          }
        },
      ),

      GoRoute(
        path: '/${AppRoutes.selectPreferredCrop}',
        builder: (context, state) => const UsersWatchlistScreen(),
      ),
      GoRoute(
        path: '/${AppRoutes.updateWatchlist}',
        builder: (context, state) => const UpdateMyWatchlistScreen(),
      ),

      /// Settings and Support Routes
      GoRoute(
        path: '/${AppRoutes.profile}',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/${AppRoutes.support}',
        builder: (context, state) => const SupportScreen(),
      ),
      GoRoute(
        path: '/${AppRoutes.accountSetting}',
        builder: (context, state) => const AccountSetting(),
      ),
      GoRoute(
        path: '/${AppRoutes.notifications}',
        builder: (context, state) => const NotificationScreen(),
      ),

      /// Utility Routes
      GoRoute(
        path: '/${AppRoutes.webView}/:heading',
        builder: (context, state) =>
            WebViewScreen(heading: state.pathParameters['heading'] ?? ''),
      ),
    ],
    redirect: (context, state) async {
      if (state.fullPath == '/') return null;
      final isConnected = await NetworkConnectivityInfo().isConnected();
      return isConnected ? null : '/${AppRoutes.noInternet}';
    },
  );

  /// -------------- Navigation Control --------------------------
  /// Manages navigation actions (push, replace, pop) using GoRouter.
  void navigateToRoute(String? route,
      {NavigationType navigationType = NavigationType.push}) {
    if (route == null) return;
    switch (navigationType) {
      case NavigationType.push:
        goRouter.push('/$route');
      case NavigationType.pushReplacement:
        goRouter.pushReplacement('/$route');
      case NavigationType.pushAndRemoveUntil:
        goRouter.go('/$route');
      case NavigationType.pop:
        while (goRouter.canPop()) {
          goRouter.pop();
        }
    }
  }
}
*/
