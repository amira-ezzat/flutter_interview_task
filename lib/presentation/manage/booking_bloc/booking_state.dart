import '../../../domain/entities/booking.dart';

abstract class BookingState {}

class BookingInitial extends BookingState {}
class BookingLoading extends BookingState {}
class BookingSuccess extends BookingState {}
class BookingCreateLoading extends BookingState {}
class BookingLoaded extends BookingState {
  final List<Booking> bookings;
  BookingLoaded(this.bookings);
}
class BookingError extends BookingState {
  final String message;
  BookingError(this.message);
}
class BookingConflict extends BookingState {
  final String message;
  BookingConflict(this.message);
}