import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/booking.dart';
import '../../../domain/usecases/get_bookings.dart';
import '../../../domain/usecases/create_booking.dart';
import 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final GetBookings getBookings;
  final CreateBooking createBooking;
  bool justAdded = false;
  List<Booking> currentBookings = [];
  DateTime _toDateTime(String date, String time) {
    final timeParts = time.split(":");

    final hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);

    final dateParts = date.split("-");

    final year = int.parse(dateParts[0]);
    final month = int.parse(dateParts[1]);
    final day = int.parse(dateParts[2]);

    return DateTime(year, month, day, hour, minute);
  }
  BookingCubit(this.getBookings, this.createBooking)
      : super(BookingInitial());

  void fetchBookings(int roomId) async {
    print("Fetch Start for room: $roomId");

    emit(BookingLoading());

    try {
      currentBookings = await getBookings(roomId);

      print("Fetch Done: ${currentBookings.length}");

      emit(BookingLoaded(currentBookings));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }
    bool isTimeAvailable(String date, String start, String end) {
      for (var booking in currentBookings) {
        if (booking.date == date) {

          final existingStart = DateTime.parse("${booking.date} ${booking.startTime}");
          final existingEnd = DateTime.parse("${booking.date} ${booking.endTime}");

          final newStart = DateTime.parse("$date $start");
          final newEnd = DateTime.parse("$date $end");

          bool isOverlap = !(newEnd.isBefore(existingStart) ||
              newStart.isAfter(existingEnd));

          if (isOverlap) return false;
        }
      }
      return true;
    }

  void addBooking(Booking booking) async {
    try {
      emit(BookingCreateLoading());

      final conflict = currentBookings.any((b) {
        if (b.date != booking.date) return false;

        final existingStart = _toDateTime(b.date, b.startTime);
        final existingEnd = _toDateTime(b.date, b.endTime);

        final newStart = _toDateTime(booking.date, booking.startTime);
        final newEnd = _toDateTime(booking.date, booking.endTime);

        return !(newEnd.isBefore(existingStart) ||
            newStart.isAfter(existingEnd));
      });

      if (conflict) {
        emit(BookingConflict("This room is already booked in this time slot"));
        return;
      }

      await createBooking(booking);

      currentBookings.add(booking);

      emit(BookingLoaded(List.from(currentBookings)));
      emit(BookingSuccess());

    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }
}