import '../../domain/entities/room.dart';
import '../../domain/repositories/rooms_repository.dart';
import '../data_sources/rooms_remote_data_source.dart';

class RoomsRepositoryImpl implements RoomsRepository {
  final RoomsRemoteDataSource remote;

  RoomsRepositoryImpl(this.remote);

  @override
  Future<List<Room>> getRooms() {
    return remote.getRooms();
  }
}