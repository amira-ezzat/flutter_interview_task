import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_rooms.dart';
import 'rooms_state.dart';

class RoomsCubit extends Cubit<RoomsState> {
  final GetRooms getRooms;

  RoomsCubit(this.getRooms) : super(RoomsInitial());

  Future<void> fetchRooms() async {
    emit(RoomsLoading());
    try {
      final rooms = await getRooms();
      emit(RoomsLoaded(rooms));
    } catch (e) {
      emit(RoomsError(e.toString()));
    }
  }
}