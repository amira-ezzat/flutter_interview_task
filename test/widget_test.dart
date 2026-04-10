// import 'package:flutter_interview_task/data/data_sources/bookings_remote_data_source.dart';
// import 'package:flutter_interview_task/data/data_sources/rooms_remote_data_source.dart';
// import 'package:flutter_interview_task/data/repositories/bookings_repository_impl.dart';
// import 'package:flutter_interview_task/data/repositories/rooms_repository_impl.dart';
// import 'package:flutter_interview_task/domain/usecases/create_booking.dart';
// import 'package:flutter_interview_task/domain/usecases/get_bookings.dart';
// import 'package:flutter_interview_task/domain/usecases/get_rooms.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:flutter_interview_task/main.dart';
//
// void main() {
//   testWidgets('App loads test', (WidgetTester tester) async {
//     final roomsRepo = RoomsRepositoryImpl(RoomsRemoteDataSource());
//     final bookingsRepo =
//     BookingsRepositoryImpl(BookingsRemoteDataSource());
//
//     await tester.pumpWidget(
//       MyApp(
//         getRooms: GetRooms(roomsRepo),
//         getBookings: GetBookings(bookingsRepo),
//         createBooking: CreateBooking(bookingsRepo),
//       ),
//     );
//
//     expect(find.text("Rooms"), findsOneWidget);
//   });
// }