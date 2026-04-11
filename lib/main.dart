import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_interview_task/presentation/manage/booking_bloc/booking_cubit.dart';
import 'package:flutter_interview_task/presentation/manage/room_bloc/rooms_cubit.dart';
import 'package:flutter_interview_task/presentation/screens/home_screen/home_screen.dart';
import 'package:flutter_interview_task/presentation/screens/splash_screen/splash_screen.dart';

import 'data/data_sources/bookings_remote_data_source.dart';
import 'data/data_sources/rooms_remote_data_source.dart';
import 'data/repositories/bookings_repository_impl.dart';
import 'data/repositories/rooms_repository_impl.dart';
import 'domain/usecases/create_booking.dart';
import 'domain/usecases/get_bookings.dart';
import 'domain/usecases/get_rooms.dart';

void main() {
  final roomsRepo = RoomsRepositoryImpl(RoomsRemoteDataSource());
  final bookingsRepo =
  BookingsRepositoryImpl(BookingsRemoteDataSource());

  runApp(
      DevicePreview(
          enabled: !kReleaseMode,
          builder: (context) =>MyApp(
    getRooms: GetRooms(roomsRepo),
    getBookings: GetBookings(bookingsRepo),
    createBooking: CreateBooking(bookingsRepo),
  )
      )
      );
}

class MyApp extends StatelessWidget {
  final GetRooms getRooms;
  final GetBookings getBookings;
  final CreateBooking createBooking;

  const MyApp({
    super.key,
    required this.getRooms,
    required this.getBookings,
    required this.createBooking,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => RoomsCubit(getRooms),
        ),
        BlocProvider(
          create: (_) => BookingCubit(getBookings, createBooking),
        ),
      ],
      child: MaterialApp(
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
        ),
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}