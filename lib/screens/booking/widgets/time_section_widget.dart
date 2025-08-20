import 'package:flutter/material.dart';

// Update the class definition to accept a callback
class TimeSectionWidget extends StatefulWidget {
  final ValueChanged<String> onTimeSelected;

  const TimeSectionWidget({Key? key, required this.onTimeSelected}) : super(key: key);

  @override
  _TimeSectionWidgetState createState() => _TimeSectionWidgetState();
}

class _TimeSectionWidgetState extends State<TimeSectionWidget> {
  final List<String> times = [
    "7:00 PM",
    "8:00 PM",
    "9:00 PM",
    "Select",
  ];

  int selectedIndex = 0; // keep track of selected tab

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: times.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final bool isSelected = i == selectedIndex;

          return GestureDetector(
            onTap: () async {
              if (times[i] == "Select") {
                // open time picker
                TimeOfDay? pickedTime = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );

                if (pickedTime != null) {
                  setState(() {
                    selectedIndex = i;
                    times[i] = pickedTime.format(context); // update value
                  });
                }
              } else {
                setState(() {
                  selectedIndex = i;
                });
              }
              // In the onTap method, add this line after setting the state
              widget.onTimeSelected(times[i]);
            },
            child: Container(
              width: 120,
              decoration: BoxDecoration(
                gradient: isSelected
                    ? RadialGradient(
                  center: Alignment.center,
                  radius: 0.8,
                  colors: [
                    const Color(0xFF05B694),
                    const Color(0xFF0AD1A9),
                  ],
                  stops: const [0.1, 1],
                )
                    : null,
                color: isSelected ? null : Colors.white,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Center(
                child: Text(
                  times[i],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
