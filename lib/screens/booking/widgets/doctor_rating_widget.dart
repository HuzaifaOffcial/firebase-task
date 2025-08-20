import 'package:flutter/material.dart';

import '../model_class/MatricCard.dart';

// import '../models_classes/MatricCard.dart';


class DoctorRatingWidget extends StatelessWidget {
  final List<RatingValueCard> metrics = [
    RatingValueCard(
      value: '7000+',
      label: 'Patients',
      icon: Icons.healing,  // You can customize these icons
    ),
    RatingValueCard(
      value: '10+',
      label: 'Years Exp.',
      icon: Icons.access_time,
    ),
    RatingValueCard(
      value: '4.9+',
      label: 'Rating',
      icon: Icons.star,
    ),
    RatingValueCard(
      value: '2400',
      label: 'Reviews',
      icon: Icons.chat,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150, // Fixed height for the section
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: metrics.length,
        separatorBuilder: (_, __) => const SizedBox(width: 3),
        itemBuilder: (_, i) {
          final metric = metrics[i];
          return Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              // color: Colors.teal.shade50, // Light teal background
              borderRadius: BorderRadius.circular(12),
              // border: Border.all(color: Colors.white),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon representing each metric

                Container(
                  // height: 45,
                  // width: 45,
                  decoration: BoxDecoration(
                    color: Colors.teal.shade300,
                    borderRadius: BorderRadius.circular(8), // Round corners
                    gradient: RadialGradient(
                        center: Alignment.center,
                        radius: 0.6,
                      colors: [
                        const Color(0xFF05B694), // 7%
                        const Color(0xFF0AD1A9), // 100%
                      ],
                      stops: const [0.1, 1],
                    )

                  ),
                  padding: const EdgeInsets.all(15),
                  child: Icon(
                    metric.icon,
                    color: Colors.white,
                    // shadows: [
                    //   BoxShadow(
                    //     color: Colors.teal.shade900,
                    //     spreadRadius: 5,
                    //     blurRadius: 10,
                    //     offset: const Offset(0, 2)
                    //   )
                    // ],
                  ),
                ),

                // Container(
                //   // height: 45,
                //   // width: 45,
                //   decoration: BoxDecoration(
                //     color: Colors.teal.shade300,
                //     borderRadius: BorderRadius.circular(8), // Round corners
                //   ),
                //   padding: const EdgeInsets.all(15),
                //   child: Icon(
                //       metric.icon,
                //       color: Colors.white,
                //   ),
                // ),
                // CircleAvatar(
                //   backgroundColor: Colors.white,
                //   radius: 22,
                //   child: Icon(metric.icon, color: Colors.teal),
                // ),
                const SizedBox(height: 8),
                Text(
                  metric.value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  metric.label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
