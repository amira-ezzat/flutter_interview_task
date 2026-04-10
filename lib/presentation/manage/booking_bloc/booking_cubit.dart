import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/booking.dart';
import '../../../domain/usecases/get_bookings.dart';
import '../../../domain/usecases/create_booking.dart';
import 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final GetBookings getBookings;
  final CreateBooking createBooking;
  bool justAdded = false;
  Map<int, List<Booking>> roomBookings = {};
  int? currentRoomId;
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
    currentRoomId = roomId;

    if (roomBookings.containsKey(roomId)) {
      emit(BookingLoaded(roomBookings[roomId]!));
      return;
    }

    emit(BookingLoading());

    try {
      final result = await getBookings(roomId);

      roomBookings[roomId] = result;

      emit(BookingLoaded(result));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }
  bool isTimeAvailable(String date, String start, String end) {
    final roomId = currentRoomId;
    final list = roomBookings[roomId] ?? [];

    for (var booking in list) {
      if (booking.date == date) {
        final existingStart = _toDateTime(booking.date, booking.startTime);
        final existingEnd = _toDateTime(booking.date, booking.endTime);

        final newStart = _toDateTime(date, start);
        final newEnd = _toDateTime(date, end);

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

      final roomId = booking.roomId;

      final list = roomBookings[roomId] ?? [];

      final conflict = list.any((b) {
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

      // update cache
      roomBookings[roomId] = [...list, booking];

      emit(BookingLoaded(roomBookings[roomId]!));
      emit(BookingSuccess());

    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }}