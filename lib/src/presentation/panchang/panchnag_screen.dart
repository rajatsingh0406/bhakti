import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class PanchangMonthList extends StatelessWidget {
  const PanchangMonthList({super.key});

  @override
  Widget build(BuildContext context) {
    Stream<List<Map<String, dynamic>>> getPanchangDataStream() {
      return FirebaseFirestore.instance
          .collection('panchang')
          .orderBy('year')
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
    }

    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: getPanchangDataStream(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return const Center(child: Text('Error fetching data'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No data available'));
        }

        final panchangData = snapshot.data!;
        return ListView.builder(
          itemCount: panchangData.length,
          itemBuilder: (context, index) {
            final monthData = panchangData[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: ExpansionTile(
                title: Text('${monthData["month"]} ${monthData["year"]}'),
                subtitle: Text('Created: ${monthData["createdAt"]}'),
                leading: Image.network(
                  monthData["calendarImageUrl"],
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
                children: [
                  ...List<Widget>.from(
                    (monthData["festivals"] as List).map(
                      (festival) => ListTile(
                        title: Text(festival["name"]),
                        subtitle: Text(festival["date"] ?? ''),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
