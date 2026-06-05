import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BookingReport extends StatelessWidget {
  const BookingReport({super.key});

  Widget reportCard(String title, int count, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Row(
            children: [
              Icon(icon, size: 35, color: color),
              const SizedBox(width: 15),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Text(
            "$count",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Report"),
        backgroundColor: Colors.orange,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xffFFF3E0), Color(0xffFFE0B2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection("bookings")
                .snapshots(),

            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              int breakfast = 0;
              int lunch = 0;
              int dinner = 0;

              for (var doc in snapshot.data!.docs) {
                if (doc['mealType'] == "Breakfast") breakfast++;
                if (doc['mealType'] == "Lunch") lunch++;
                if (doc['mealType'] == "Dinner") dinner++;
              }

              return Column(
                children: [
                  reportCard(
                    "Breakfast Bookings",
                    breakfast,
                    Icons.free_breakfast,
                    Colors.orange,
                  ),

                  reportCard(
                    "Lunch Bookings",
                    lunch,
                    Icons.lunch_dining,
                    Colors.green,
                  ),

                  reportCard(
                    "Dinner Bookings",
                    dinner,
                    Icons.dinner_dining,
                    Colors.deepPurple,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
