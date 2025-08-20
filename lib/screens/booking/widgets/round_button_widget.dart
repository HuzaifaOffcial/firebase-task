import 'package:flutter/material.dart';

// import '../../all_appoinments/all_appoinments.dart';
// import '../../all_appoinments/appointment.dart';
import '../../booking/book_appointement.dart';

class RoundButtonWidget extends StatelessWidget {

  final VoidCallback onPressed;

  const RoundButtonWidget({Key? key, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320, // Adjust width as needed
      height: 50, // Adjust height as needed
      decoration: BoxDecoration(
        color: Colors.teal.shade300, // Button color
        borderRadius: BorderRadius.circular(30), // Rounded corners
          gradient: RadialGradient(
              center: Alignment.center,
              radius: 0.8,
            colors: [
              const Color(0xFF05B694), // 7%
              const Color(0xFF0AD1A9), // 100%
            ],
            stops: const [0.1, 1],
          ),
        boxShadow: [ // Add boxShadow here
          BoxShadow(
            color: Colors.black.withOpacity(0.3), // Shadow color with some transparency
            spreadRadius: 1, // How far the shadow spreads
            blurRadius: 5, // How blurry the shadow is
            offset: Offset(0, 3), // Changes position of shadow (dx, dy)
          ),
        ],
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          // Ensure the TextButton itself doesn't add unwanted visual effects
          // that might interfere with the container's shadow or shape.
          // For simple text, often no special styling is needed here if the container handles shape and color.
          // If you want to ensure the splash effect is contained:
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: EdgeInsets.zero, // If your container already manages padding effectively
        ),
        onPressed: onPressed,
        child: const Center( // Center the text within the button/container
          child: Text(
            'Book Appointment',
            style: TextStyle(
              color: Colors.white, // Text color
              fontSize: 16, // Font size
              fontWeight: FontWeight.bold, // Bold text
            ),
          ),
        ),
      ),
    );
  }
}
