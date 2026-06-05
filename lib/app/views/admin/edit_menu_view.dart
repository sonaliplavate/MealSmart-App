import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditMenuView extends StatelessWidget {
  const EditMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Menu"),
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

        child: StreamBuilder(
          stream: FirebaseFirestore.instance.collection("menu").snapshots(),

          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            return ListView(
              padding: const EdgeInsets.all(15),

              children: snapshot.data!.docs.map((doc) {
                TextEditingController breakfast = TextEditingController(
                  text: doc['breakfast'],
                );

                TextEditingController lunch = TextEditingController(
                  text: doc['lunch'],
                );

                TextEditingController dinner = TextEditingController(
                  text: doc['dinner'],
                );

                return Container(
                  margin: const EdgeInsets.only(bottom: 20),

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),

                    boxShadow: [
                      BoxShadow(
                        blurRadius: 10,
                        color: Colors.black.withOpacity(0.1),
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      const Icon(
                        Icons.restaurant_menu,
                        size: 45,
                        color: Colors.orange,
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Edit Today's Menu",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextField(
                        controller: breakfast,

                        decoration: InputDecoration(
                          labelText: "Breakfast",
                          prefixIcon: const Icon(Icons.free_breakfast),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      TextField(
                        controller: lunch,

                        decoration: InputDecoration(
                          labelText: "Lunch",
                          prefixIcon: const Icon(Icons.lunch_dining),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      TextField(
                        controller: dinner,

                        decoration: InputDecoration(
                          labelText: "Dinner",
                          prefixIcon: const Icon(Icons.dinner_dining),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 45,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          onPressed: () {
                            FirebaseFirestore.instance
                                .collection("menu")
                                .doc(doc.id)
                                .update({
                                  "breakfast": breakfast.text,
                                  "lunch": lunch.text,
                                  "dinner": dinner.text,
                                });

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Menu Updated")),
                            );
                          },

                          child: const Text(
                            "Update Menu",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }
}
