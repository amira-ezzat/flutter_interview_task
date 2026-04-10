import '../entities/booking.dart';
import '../repositories/bookings_repository.dart';

class CreateBooking {
  final BookingsRepository repository;

  CreateBooking(this.repository);

  Future<void> call(Booking booking) {
    return repository.createBooking(booking);
  }
}