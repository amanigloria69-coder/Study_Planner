import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
//STATIC:Application configuration
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Study Planner',
      debugShowCheckedModeBanner: false,
      home: const StudyPlannerScreen(),
    );
  }
}
//STATIC:Main screen of the application
class StudyPlannerScreen extends StatelessWidget {
  const StudyPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //STATIC: hardcoded list of study goals
    final goals = [
      {'subject': 'OOP', 'hours': 5},
      {'subject': 'Data Structures', 'hours': 3},
      {'subject': 'Algorithms', 'hours': 4},
      {'subject': 'Database Systems', 'hours': 2},
      {'subject': 'Operating Systems', 'hours': 3},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Study Planner'),
      ),
      //STATIC:Page layout with padding and a column containing the title and a list of study goals
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Study Goals',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            //STATIC:Goal cards
            Expanded(
              child: ListView.builder(
                itemCount: goals.length,
                itemBuilder: (context, index) {
                  final goal = goals[index];

                  return Card(
                    child: ListTile(
                      title: Text(goal['subject'] as String),
                      subtitle: Text('${goal['hours']} hours'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      //STATIC:Floating action button for adding new study goals
      floatingActionButton: FloatingActionButton(
        onPressed: null,
        child: const Icon(Icons.add),
      ),
    );
  }
}
