import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manage/room_bloc/rooms_cubit.dart';
import '../../../manage/room_bloc/rooms_state.dart';
import '../widgets/room_card_widget.dart';

class RoomsScreen extends StatelessWidget {
  const RoomsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rooms')),
      body: BlocBuilder<RoomsCubit, RoomsState>(
        builder: (context, state) {
          if (state is RoomsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is RoomsLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: state.rooms.length,
              itemBuilder: (context, index) {
                final room = state.rooms[index];

                return RoomCard(room: room);
              },
            );
          } else if (state is RoomsError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),
    );
  }
}