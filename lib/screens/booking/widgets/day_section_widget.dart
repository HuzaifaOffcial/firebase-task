// day_section_widget.dart
import 'package:flutter/material.dart';
import '../model_class/data_card.dart';

class DaySectionWidget extends StatefulWidget {
  final ValueChanged<String> onDaySelected;
  final String? initialDate; // Only the date part like "15 Oct"

  const DaySectionWidget({
    Key? key,
    required this.onDaySelected,
    this.initialDate,
  }) : super(key: key);

  @override
  _DaySectionWidgetState createState() => _DaySectionWidgetState();
}

class _DaySectionWidgetState extends State<DaySectionWidget> {
  late List<DataCard> metrics;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    // Get current dates
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final nextDay = today.add(const Duration(days: 2));

    metrics = [
      DataCard(label: 'Today', date: _formatDate(today)),
      DataCard(label: 'Tomorrow', date: _formatDate(tomorrow)),
      DataCard(label: 'Next Day', date: _formatDate(nextDay)),
      DataCard(label: 'Custom', date: 'Select'),
    ];

    // Set initial selection based on stored date
    if (widget.initialDate != null && widget.initialDate!.isNotEmpty) {
      _setInitialSelection(widget.initialDate!);
    }
  }

  String _formatDate(DateTime date) {
    const months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    return "${date.day} ${months[date.month - 1]}";
  }

  void _setInitialSelection(String storedDate) {
    // Check if stored date matches any of the first three tabs
    for (int i = 0; i < 3; i++) {
      if (metrics[i].date == storedDate) {
        setState(() {
          selectedIndex = i;
        });
        return;
      }
    }

    // If no match found, set custom tab as active with the stored date
    setState(() {
      selectedIndex = 3;
      metrics[3] = DataCard(label: 'Custom', date: storedDate);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: metrics.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final metric = metrics[i];
          final isSelected = i == selectedIndex;

          return GestureDetector(
            onTap: () async {
              if (metric.label == 'Custom') {
                final pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );

                if (pickedDate != null) {
                  final formattedDate = _formatDate(pickedDate);
                  setState(() {
                    selectedIndex = i;
                    metrics[i] = DataCard(label: 'Custom', date: formattedDate);
                  });
                  widget.onDaySelected(formattedDate);
                }
              } else {
                setState(() {
                  selectedIndex = i;
                });
                widget.onDaySelected(metric.date);
              }
            },
            child: Container(
              width: 120,
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const RadialGradient(
                  center: Alignment.center,
                  radius: 0.8,
                  colors: [
                    Color(0xFF05B694),
                    Color(0xFF0AD1A9),
                  ],
                  stops: [0.1, 1],
                )
                    : null,
                color: isSelected ? null : Colors.white,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    metric.label,
                    style: TextStyle(
                      fontSize: 14,
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                  Text(
                    metric.date,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}