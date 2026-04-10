import 'package:dio/dio.dart';
import 'package:flutter_interview_task/core/api/dio_helper.dart';
import '../models/room_model.dart';

class RoomsRemoteDataSource {
  Future<List<RoomModel>> getRooms() async {
    final response = await DioHelper.dio.get('/items/rooms');

    List data = response.data['data'];

    return data.map((e) => RoomModel.fromJson(e)).toList();
  }
}