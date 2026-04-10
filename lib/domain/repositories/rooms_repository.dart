import '../entities/room.dart';

abstract class RoomsRepository {
  Future<List<Room>> getRooms();
}