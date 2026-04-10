import 'package:flutter_interview_task/core/api/dio_helper.dart';

import '../models/booking_model.dart';

class BookingsRemoteDataSource {
  Future<List<BookingModel>> getBookings(int roomId) async {
    final response = await DioHelper.dio.get(
        '/items/bookings?filter[room_id][_eq]=$roomId&t=${DateTime.now().millisecondsSinceEpoch}'
    );
    List data = response.data['data'];

    return data.map((e) => BookingModel.fromJson(e)).toList();
  }

  Future<void> createBooking(BookingModel booking) async {
    await DioHelper.dio.post(
      '/items/bookings',
      data: booking.toJson(),
    );
  }
}