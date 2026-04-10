import '../../domain/entities/booking.dart';

class BookingModel extends Booking {
  BookingModel({
    required super.roomId,
    required super.date,
    required super.startTime,
    required super.endTime,
    required super.userName,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      roomId: json['room_id'],
      date: json['date'],
      startTime: json['start_time'],
      endTime: json['end_time'],
      userName: json['user_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "room_id": roomId,
      "date": date,
      "start_time": startTime,
      "end_time": endTime,
      "user_name": userName,
    };
  }
  Booking toEntity() {
    return Booking(
      roomId: roomId,
      date: date,
      startTime: startTime,
      endTime: endTime,
      userName: userName,
    );
  }
}