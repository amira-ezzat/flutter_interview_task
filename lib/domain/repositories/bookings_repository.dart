import '../entities/booking.dart';

abstract class BookingsRepository {
  Future<List<Booking>> getBookings(int roomId);
  Future<void> createBooking(Booking booking);
}