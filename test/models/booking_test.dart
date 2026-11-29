import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/booking.dart';

void main() {
  group('Booking model tests', () {
    test('creates a Booking instance with given properties', () {
      const booking = Booking(
        id: 1,
        bookingNumber: 1001,
        summary: '2 x Inception',
        total: 13.50,
        date: '20/10/2026 18:45',
      );

      expect(booking.id, 1);
      expect(booking.bookingNumber, 1001);
      expect(booking.summary, '2 x Inception');
      expect(booking.total, 13.50);
      expect(booking.date, '20/10/2026 18:45');
    });

    test('new booking has no id and leaves it out of the map', () {
      const booking = Booking(
        bookingNumber: 1001,
        summary: '2 x Inception',
        total: 13.50,
        date: '20/10/2026 18:45',
      );

      expect(booking.id, isNull);
      expect(booking.toMap(), <String, Object?>{
        'booking_number': 1001,
        'summary': '2 x Inception',
        'total': 13.50,
        'date': '20/10/2026 18:45',
      });
    });

    test('Map conversion', () {
      final Map<String, Object?> map = <String, Object?>{
        'id': 2,
        'booking_number': 1002,
        'summary': '1 x The Thing',
        'total': 7.50,
        'date': '27/10/2026 19:30',
      };

      final Booking booking = Booking.fromMap(map);

      expect(booking.id, 2);
      expect(booking.bookingNumber, 1002);
      expect(booking.summary, '1 x The Thing');
      expect(booking.total, 7.50);
      expect(booking.date, '27/10/2026 19:30');
      expect(booking.toMap(), map);
    });

    test('Map turns whole-number total into a double', () {
      final Map<String, Object?> map = <String, Object?>{
        'id': 3,
        'booking_number': 1003,
        'summary': '3 x The Thing',
        'total': 20,
        'date': '28/10/2026 12:10',
      };

      final Booking booking = Booking.fromMap(map);

      expect(booking.total, isA<double>());
      expect(booking.total, 20.0);
    });
  });
}
