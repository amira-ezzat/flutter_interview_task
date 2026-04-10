import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_interview_task/core/utils/app_colors.dart';
import '../../manage/booking_bloc/booking_cubit.dart';
import '../../manage/room_bloc/rooms_cubit.dart';
import '../../manage/room_bloc/rooms_state.dart';
import '../booking_screen/booking/room_bookings_list_screen.dart';
import '../room_screen/room/rooms_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RoomsCubit, RoomsState>(
      builder: (context, state) {
        if (state is RoomsLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is RoomsLoaded) {
          final pages = [
            RoomsScreen(),
            RoomBookingsList(rooms: state.rooms),
          ];

          return Scaffold(
            body: pages[_selectedIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) {
                setState(() => _selectedIndex = index);

                if (index == 1) {
                  final rooms = (context.read<RoomsCubit>().state as RoomsLoaded).rooms;
                  final firstRoomId = rooms[0].id;

                  context.read<BookingCubit>().fetchBookings(firstRoomId);
                }
              }   ,
              selectedItemColor: AppColors.blue,
              unselectedItemColor: Colors.grey,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.meeting_room),
                  label: "Rooms",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.list),
                  label: "Bookings",
                ),
              ],
            ),
          );
        } else if (state is RoomsError) {
          return Center(child: Text(state.message));
        }

        return SizedBox();
      },
    );
  }
}