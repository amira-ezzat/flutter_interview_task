import 'package:flutter/material.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../domain/entities/room.dart';

class BookingTabBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController controller;
  final List<Room> rooms;

  const BookingTabBar({super.key, required this.controller, required this.rooms});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: controller,
      labelColor: AppColors.blue,
      unselectedLabelColor: Colors.grey,
      labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      indicatorColor: AppColors.blue,
      indicatorWeight: 3,
      tabs: rooms.map((r) => Tab(text: "Room ${r.name}")).toList(),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}