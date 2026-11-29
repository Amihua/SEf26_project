import 'package:flutter_test/flutter_test.dart';
import 'package:wolfbite/routing/app_route_access.dart';

void main() {
  group('appRouteRedirect', () {
    test('allows signed-out shoppers to open authentication routes', () {
      expect(appRouteRedirect(isAuthenticated: false, path: '/login'), isNull);
      expect(appRouteRedirect(isAuthenticated: false, path: '/signup'), isNull);
    });

    test('allows the synthetic rehearsal without credentials', () {
      expect(
        appRouteRedirect(isAuthenticated: false, path: wolfGuardRehearsalPath),
        isNull,
      );
    });

    test('keeps every shopper-data route protected', () {
      for (final path in ['/scan', '/basket', '/balances', '/receipt']) {
        expect(
          appRouteRedirect(isAuthenticated: false, path: path),
          '/login',
          reason: '$path must still require authentication',
        );
      }
    });

    test('redirects signed-in shoppers away from authentication routes', () {
      expect(appRouteRedirect(isAuthenticated: true, path: '/login'), '/scan');
      expect(appRouteRedirect(isAuthenticated: true, path: '/signup'), '/scan');
    });

    test('allows signed-in shoppers to use app and rehearsal routes', () {
      expect(appRouteRedirect(isAuthenticated: true, path: '/basket'), isNull);
      expect(
        appRouteRedirect(isAuthenticated: true, path: wolfGuardRehearsalPath),
        isNull,
      );
    });
  });
}
