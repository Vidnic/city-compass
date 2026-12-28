import 'package:flutter_test/flutter_test.dart';
import 'package:city_compass/models/geo_point.dart';

void main() {

  GeoPoint north = GeoPoint(90.0, 0.0);
  GeoPoint west = GeoPoint(0.0, 0.0);

  group('', () {
    test('', () {
      expect(north.distanceTo(north), 0);
    });

    test('', () {
      expect(north.bearingTo(west), 180.0);
    });
  });
}