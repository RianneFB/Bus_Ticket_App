import 'package:flutter/material.dart';

class BuyTicketButton extends StatelessWidget {
  const BuyTicketButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.86,
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFFB6FF37),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          "Buy Ticket",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}