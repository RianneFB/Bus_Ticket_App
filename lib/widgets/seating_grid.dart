import 'package:flutter/material.dart';

class SeatingGrid extends StatelessWidget {
  const SeatingGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  seat("A1", selected: true),
                  seat("A5"),
                  seat("A9", available: false),
                  seat("A13"),
                  seat("A17"),
                ],
              ),
              const SizedBox(width: 10),
              Column(
                children: [
                  seat("A2", available: false),
                  seat("A6", available: false),
                  seat("A10"),
                  seat("A14", available: false),
                  seat("A18", available: false),
                ],
              ),
              const SizedBox(width: 34),
              Column(
                children: [
                  seat("A3"),
                  seat("A7", available: false),
                  seat("A11"),
                  seat("A15", selected: true),
                  seat("A19", available: false),
                ],
              ),
              const SizedBox(width: 10),
              Column(
                children: [
                  seat("A4", available: false),
                  seat("A8"),
                  seat("A12", available: false),
                  seat("A16"),
                  seat("A20"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
Widget seat(String label, {bool selected = false, bool available = true}) {
  Color bg;
  Color textUnavailableColor;

  if (!available) {
    bg = Colors.white.withOpacity(0.05); 
    textUnavailableColor = Colors.white.withOpacity(0.4);
  } else if (selected) {
    bg = const Color(0xFFB6FF37);
  } else {
    bg = Colors.white.withOpacity(0.2);
  }

  Color textColor = selected ? Colors.black : Colors.white.withOpacity(0.9);

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Container(
      width: 64,
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 20,
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}