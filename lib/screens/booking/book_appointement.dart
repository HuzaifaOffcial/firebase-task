// book_appointement.dart
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_task/screens/booking/widgets/day_section_widget.dart';
import 'package:firebase_task/screens/booking/widgets/doctor_rating_widget.dart';
import 'package:firebase_task/screens/booking/widgets/drop_down_field.dart';
import 'package:firebase_task/screens/booking/widgets/round_button_widget.dart';
import 'package:firebase_task/screens/booking/widgets/time_section_widget.dart';
import 'package:firebase_task/screens/booking/model_class/appointment_model.dart';

class AppointementScreen extends StatefulWidget {
  const AppointementScreen({super.key});

  @override
  State<AppointementScreen> createState() => _AppointementScreenState();
}

class _AppointementScreenState extends State<AppointementScreen> {
  final DatabaseReference _databaseRef = FirebaseDatabase.instance.ref().child('appointments');
  final TextEditingController _problemController = TextEditingController();

  String selectedDate = ''; // This will store only the date like "15 Oct"
  String selectedTime = '7:00 PM';
  String? _storedDate;
  bool _isLoading = true;

  final relations = const ['Self', 'Father', 'Mother', 'Spouse', 'Sibling', 'Other'];
  String? selectedRelation = 'Self';

  final gender = const ['Male', 'Female'];
  String? selectedgender = 'Male';

  final age = const ['1', '2', '4', '5', '6', '7', '9', '10', '11', '12', '13', '14', '15' , '16', '17', '18', '19', '20','21','22','23','24','25','26','27','28','29','30','31','32','33','34','35','36','37','38','39','40','41','42','43','44','45','46','47','48','49','50','51','52','53','54','55','56','57','58','59','60','61','62','63','64','65','66','67','68','69','70'];
  String? selectedage = '18';

  @override
  void initState() {
    super.initState();
    _readAppointmentData();
  }

  @override
  void dispose() {
    _problemController.dispose();
    super.dispose();
  }

  void _bookAppointment() async {
    try {
      const userId = 'current_user_id';

      final appointment = Appointment(
        doctorName: 'Dr. Jenny William',
        relation: selectedRelation ?? 'Self',
        gender: selectedgender ?? 'Male',
        age: selectedage ?? '18',
        problem: _problemController.text,
        day: selectedDate,
        time: selectedTime,
        timestamp: DateTime.now(),
      );

      await _databaseRef.child(userId).set(appointment.toMap());

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Appointment booked successfully!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to book appointment: $e')),
      );
    }
  }

  void _readAppointmentData() async {
    try {
      setState(() => _isLoading = true);

      const userId = 'current_user_id';
      final event = await _databaseRef.child(userId).once();
      final snapshot = event.snapshot;

      if (snapshot.value != null) {
        final appointmentData = Map<String, dynamic>.from(snapshot.value as Map);
        final appointment = Appointment.fromMap(appointmentData);

        setState(() {
          selectedRelation = appointment.relation;
          selectedgender = appointment.gender;
          selectedage = appointment.age;
          _problemController.text = appointment.problem;
          _storedDate = appointment.day;
          selectedDate = appointment.day;
          selectedTime = appointment.time;
        });
      }
    } catch (e) {
      print('Error reading appointment data: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text('Dr. Jenny'),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Dr. Jenny'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Container(
              width: 320,
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
                image: const DecorationImage(
                  image: AssetImage('assets/images/girl_pic.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Text('Dr. Jenny William', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Dentist', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
             DoctorRatingWidget(),
            const SizedBox(height: 15),
            const Text('Day', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            DaySectionWidget(
              onDaySelected: (date) {
                setState(() => selectedDate = date);
              },
              initialDate: _storedDate,
            ),
            const SizedBox(height: 20),
            const Text('Time', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            TimeSectionWidget(
              onTimeSelected: (time) {
                setState(() => selectedTime = time);
              },
            ),
            const SizedBox(height: 15),
            const Text('Booking for', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SelectDropdownField<String>(
              items: relations,
              itemLabelBuilder: (v) => v,
              initialValue: selectedRelation,
              hintText: 'Self',
              textStyle: const TextStyle(color: Colors.grey, fontSize: 16),
              onChanged: (v) => setState(() => selectedRelation = v),
            ),
            const SizedBox(height: 20),
            const Text('Gender', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SelectDropdownField<String>(
              items: gender,
              itemLabelBuilder: (v) => v,
              initialValue: selectedgender,
              hintText: 'Male',
              textStyle: const TextStyle(color: Colors.grey, fontSize: 16),
              onChanged: (v) => setState(() => selectedgender = v),
            ),
            const SizedBox(height: 20),
            const Text('Age', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: SelectDropdownField<String>(
                items: age,
                itemLabelBuilder: (v) => v,
                initialValue: selectedage,
                hintText: '18',
                textStyle: const TextStyle(color: Colors.grey, fontSize: 16),
                onChanged: (v) => setState(() => selectedage = v),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Write Your Problem', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextFormField(
                controller: _problemController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Write Here',
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            RoundButtonWidget(
              onPressed: _bookAppointment,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}