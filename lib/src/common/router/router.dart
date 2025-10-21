import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logman/logman.dart';
import 'package:pack_bag/src/common/common.dart';
import 'package:pack_bag/src/features/features.dart';

part 'routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _shellNavigatorKeyHome = GlobalKey<NavigatorState>(debugLabel: 'home');
final _shellNavigatorKeyExplore =
    GlobalKey<NavigatorState>(debugLabel: 'explore');
final _shellNavigatorKeySettings = GlobalKey<NavigatorState>(
  debugLabel: 'settings',
);

final router = GoRouter(
  initialLocation: Routes.splash.path,
  navigatorKey: _rootNavigatorKey,
  observers: [
    LogmanNavigatorObserver(),
  ],
  routes: [
    GoRoute(
      path: Routes.splash.path,
      name: Routes.splash.name,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: Routes.createTrip.path,
      name: Routes.createTrip.name,
      builder: (context, state) => const CreateTripPage(),
    ),
    GoRoute(
      path: Routes.tripDetails.path,
      name: Routes.tripDetails.name,
      builder: (context, state) {
        return const TripDetailsPage();
      },
    ),
    StatefulShellRoute.indexedStack(
      pageBuilder: (context, state, navigationShell) {
        return RootPage(
          statefulNavigationShell: navigationShell,
        ).pageTransition(state: state);
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: _shellNavigatorKeyHome,
          observers: [
            LogmanNavigatorObserver(),
          ],
          routes: [
            GoRoute(
              path: Routes.home.path,
              name: Routes.home.name,
              pageBuilder: (context, state) {
                return const HomePage().pageTransition(state: state);
              },
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellNavigatorKeyExplore,
          observers: [
            LogmanNavigatorObserver(),
          ],
          routes: [
            GoRoute(
              path: Routes.explore.path,
              name: Routes.explore.name,
              pageBuilder: (context, state) {
                return const ExplorePage().pageTransition(state: state);
              },
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellNavigatorKeySettings,
          observers: [
            LogmanNavigatorObserver(),
          ],
          routes: [
            GoRoute(
              path: Routes.settings.path,
              name: Routes.settings.name,
              pageBuilder: (context, state) {
                return const SettingsPage().pageTransition(state: state);
              },
            ),
          ],
        ),
      ],
    ),
  ],
);
