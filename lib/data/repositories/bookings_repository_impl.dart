import '../../domain/entities/booking.dart';
import '../../domain/repositories/bookings_repository.dart';
import '../data_sources/bookings_remote_data_source.dart';
import '../models/booking_model.dart';

class BookingsRepositoryImpl implements BookingsRepository {
  final BookingsRemoteDataSource remote;

  BookingsRepositoryImpl(this.remote);

  @override
  @override
  Future<List<Booking>> getBookings(int roomId) async {
    final models = await remote.getBookings(roomId);

    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> createBooking(Booking booking) {
    return remote.createBooking(
      BookingModel(
        roomId: booking.roomId,
        date: booking.date,
        startTime: booking.startTime,
        endTime: booking.endTime,
        userName: booking.userName,
      ),
    );
  }
}