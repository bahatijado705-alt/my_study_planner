import 'package:flutter/material.dart';

void main() {
  runApp(const StudyPlannerApp());
}

// STATIC: Root application widget
class StudyPlannerApp extends StatelessWidget {
  const StudyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudyPlannerHome(),
    );
  }
}

// STATIC: Fixed home screen with no state or logic
class StudyPlannerHome extends StatelessWidget {
  const StudyPlannerHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: Top navigation bar
      appBar: AppBar(title: const Text('My Study Planner')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            // STATIC: Section heading
            Text(
              'Study Goals',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            // STATIC: Hard-coded goal cards
            Card(
              child: ListTile(
                title: Text('Mobile App Development'),
                subtitle: Text('4 hours'),
              ),
            ),
            Card(
              child: ListTile(
                title: Text('Database Systems'),
                subtitle: Text('3 hours'),
              ),
            ),
            Card(
              child: ListTile(
                title: Text('Discrete Mathematics'),
                subtitle: Text('2 hours'),
              ),
            ),
          ],
        ),
      ),
      // STATIC: Placeholder action button
      floatingActionButton: FloatingActionButton(
        onPressed: null,
        child: Icon(Icons.add),
      ),
    );
  }
}
