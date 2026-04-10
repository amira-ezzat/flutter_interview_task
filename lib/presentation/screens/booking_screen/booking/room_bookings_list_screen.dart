import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/entities/room.dart';
import '../../../manage/booking_bloc/booking_cubit.dart';
import '../../../manage/booking_bloc/booking_state.dart';
import '../widgets/booking_card_widget.dart';
import '../widgets/booking_tab_bar.dart';

class RoomBookingsList extends StatefulWidget {
  final List<Room> rooms;

  const RoomBookingsList({super.key, required this.rooms});

  @override
  State<RoomBookingsList> createState() => _RoomBookingsListState();
}

class _RoomBookingsListState extends State<RoomBookingsList>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: widget.rooms.length,
      vsync: this,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final roomId = widget.rooms[0].id;
      context.read<BookingCubit>().fetchBookings(roomId);
    });

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;

      final roomId = widget.rooms[_tabController.index].id;
      print("Switched to room: $roomId");

      context.read<BookingCubit>().fetchBookings(roomId);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Room Bookings"),
        bottom: BookingTabBar(
          controller: _tabController,
          rooms: widget.rooms,
        ),
      ),
      body: BlocBuilder<BookingCubit, BookingState>(

        builder: (context, state) {
          print("UI Rebuild: $state");

          if (state is BookingLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is BookingLoaded) {
            final roomBookings = state.bookings;

            if (roomBookings.isEmpty) {
              return const Center(child: Text("No bookings for this room."));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: roomBookings.length,
              itemBuilder: (_, index) =>
                  BookingCard(booking: roomBookings[index]),
            );
          }

          if (state is BookingError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),
    );
  }
}