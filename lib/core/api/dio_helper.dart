import 'package:dio/dio.dart';

class DioHelper {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://employeevoice.hub2.icall.com.eg",
      headers: {
        "Content-Type": "application/json",
      },
    ),
  );
}