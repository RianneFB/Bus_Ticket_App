import 'package:bus_ticket/widgets/seating_grid.dart';
import 'package:bus_ticket/widgets/ticket_purch_button.dart';
import 'package:bus_ticket/widgets/custom_app_bar.dart';
import 'package:bus_ticket/widgets/est_arrival_time.dart';
import 'package:bus_ticket/widgets/destination_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BuyTickets extends StatelessWidget {
  const BuyTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Color.fromARGB(255, 161, 255, 54),
        statusBarIconBrightness: Brightness.light,
      ),
      // Add a safeArea to avoid intrusions
      child: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            colors: [ // gradient colors
              Color.fromARGB(255, 161, 255, 54),
              Color.fromARGB(255, 30, 33, 27),
              Color.fromARGB(255, 30, 33, 27),
              Color.fromARGB(255, 30, 33, 27),
            ],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                const CustomAppBar(),
                const SizedBox(height: 16.0),
                const TripDestination(),
                const SizedBox(height: 24.0),
                const Center(
                  child:ETABar()
                ),
                const SizedBox(height: 24.0),
                const SeatingGrid(),
                const SizedBox(height: 24.0),
                const BuyTicketButton()
              ],
            ),
          ),
        ),
      ),
    ));
  }
}