import 'dart:math';

class GeoPoint {
  const GeoPoint(this.lat, this.lon);

  final double lat;
  final double lon;

  double distanceTo(GeoPoint p) {
    final dlat = radian(p.lat - lat);
    final dlon = radian(p.lon - lon);
    const rad = 6371000.0;
    final a =
        pow(sin(dlat / 2), 2) +
        cos(radian(lat)) * cos(radian(p.lat)) * pow(sin(dlon / 2), 2);
    return 2 * rad * asin(sqrt(a));
  }

  double bearingTo(GeoPoint p) {
    final dlon = radian(p.lon - lon);
    final x = sin(dlon) * cos(radian(p.lat));
    final y =
        cos(radian(lat)) * sin(radian(p.lat)) -
        sin(radian(lat)) * cos(radian(p.lat)) * cos(dlon);
    return (atan2(x, y) * 180 / pi + 360) % 360;
  }

  double radian(double degree) => degree * pi / 180;
}
