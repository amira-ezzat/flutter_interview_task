import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/entities/booking.dart';
import '../../../manage/booking_bloc/booking_cubit.dart';
import '../../../manage/booking_bloc/booking_state.dart';
import '../widgets/book_button_widget.dart';
import '../widgets/date_timePicker_widget.dart';
import '../widgets/name_field_widget.dart';

class CreateBookingScreen extends StatefulWidget {
  final int roomId;

  const CreateBookingScreen({super.key, required this.roomId});

  @override
  State<CreateBookingScreen> createState() => _CreateBookingScreenState();
}

class _CreateBookingScreenState extends State<CreateBookingScreen> {
  final nameController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? startTime;
  TimeOfDay? endTime;

  @override
  void initState() {
    super.initState();
    context.read<BookingCubit>().fetchBookings(widget.roomId);
  }


  String formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return "$hour:$minute";
  }


  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Future<void> pickStartTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() => startTime = picked);
    }
  }

  Future<void> pickEndTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() => endTime = picked);
    }
  }


  void submitBooking() {
    if (selectedDate == null ||
        startTime == null ||
        endTime == null ||
        nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    if (formatTime(startTime!).compareTo(formatTime(endTime!)) >= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("End time must be after start time")),
      );
      return;
    }

    context.read<BookingCubit>().addBooking(
      Booking(
        roomId: widget.roomId,
        date: selectedDate!.toIso8601String().split('T')[0],
        startTime: formatTime(startTime!),
        endTime: formatTime(endTime!),
        userName: nameController.text,
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Book Room"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            /// Name
            NameField(controller: nameController),

            SizedBox(height: 20),

            /// Date
            CustomPicker(
              text: selectedDate == null
                  ? "Select Date"
                  : "${selectedDate!.toLocal()}".split(' ')[0],
              icon: Icons.calendar_today,
              onTap: pickDate,
            ),

            SizedBox(height: 20),

            /// Start Time
            CustomPicker(
              text: startTime == null
                  ? "Start Time"
                  : startTime!.format(context),
              icon: Icons.access_time,
              onTap: pickStartTime,
            ),

            SizedBox(height: 20),

            /// End Time
            CustomPicker(
              text: endTime == null
                  ? "End Time"
                  : endTime!.format(context),
              icon: Icons.access_time,
              onTap: pickEndTime,
            ),

            SizedBox(height: 30),

            /// Button + State Handling
            BlocConsumer<BookingCubit, BookingState>(
                listener: (context, state) {
                  if (state is BookingSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Booking successful"),
                        backgroundColor: Colors.green,
                      ),
                    );

                    Navigator.pop(context, widget.roomId);
                  }
                  if (state is BookingError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.message)),
                    );
                  }

                  if (state is BookingConflict) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
              builder: (context, state) {
                return BookButton(
                  isLoading: state is BookingCreateLoading,
                  onPressed: submitBooking,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}