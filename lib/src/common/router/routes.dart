part of 'router.dart';

enum Routes {
  splash('Splash', '/'),
  home('Home', '/home'),
  createTrip('CreateTrip', '/create-trip'),
  tripDetails('TripDetails', '/trip-details'),
  explore('Explore', '/explore'),
  settings('Settings', '/settings');

  final String name;
  final String path;

  const Routes(this.name, this.path);
}
