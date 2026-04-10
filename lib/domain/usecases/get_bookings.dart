import '../entities/booking.dart';
import '../repositories/bookings_repository.dart';

class GetBookings {
  final BookingsRepository repository;

  GetBookings(this.repository);

  Future<List<Booking>> call(int roomId) {
    return repository.getBookings(roomId);
  }
}