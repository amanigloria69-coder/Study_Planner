import 'package:material_ui/material_ui.dart';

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
class StudyPlannerScreen extends StatefulWidget {
  const StudyPlannerScreen({super.key});

  @override
  State<StudyPlannerScreen> createState() =>
  _StudyPlannerScreenState();
}
class _StudyPlannerScreenState extends State<StudyPlannerScreen> {

 //LOGIC:in-memory list of study goals
   final List<Map<String, dynamic>>goals =[
      {'subject': 'OOP', 'hours': 5,'done':false},
      {'subject': 'Data Structures', 'hours': 3,'done':false},
      {'subject': 'Algorithms', 'hours': 4,'done':false},
      {'subject': 'Database Systems', 'hours': 2,'done':false},
      {'subject': 'Operating Systems', 'hours': 3,'done':false},
    ];

  // LOGIC: Add a sample goal
  void addGoal() {
    setState(() {
      goals.add({
        'subject': 'New Study Goal',
        'hours': 1,
        'done': false,
      });
    });
  }

  // LOGIC: Toggle whether a goal is done
  void toggleGoal(int index) {
    setState(() {
      goals[index]['done'] = !(goals[index]['done'] as bool);
    });
  }

  // LOGIC: Remove a goal
  void deleteGoal(int index) {
    setState(() {
      goals.removeAt(index);
    });
  }

 @override
 Widget build(BuildContext context){
   return Scaffold(
     appBar: AppBar(
       title: const Text('My Study Planner'),
      ),
     body: Padding(padding: const EdgeInsets.all(16.0),
     child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('My Study Goals',
        style: TextStyle( fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        
        // CONNECTION: Display each goal from the state list and connect its actions
        Expanded(child: ListView.builder(
          itemCount: goals.length,
          itemBuilder: (context, index){
            final goal = goals[index];

            return Card(
              child: ListTile(
                onTap: () => toggleGoal(index),
                leading: Checkbox(
                  value: goal['done'] as bool,
                  onChanged: (_) => toggleGoal(index),
                ),
                title: Text(
                  goal['subject'] as String,
                  style: TextStyle(
                    decoration: goal['done'] as bool
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
                subtitle: Text('${goal['hours']} hours'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => deleteGoal(index),
                ),
              ),
            );

          },
        ))

      ],
     ),),
     // CONNECTION: Connect the floating action button to the add function
      floatingActionButton: FloatingActionButton(
        onPressed: addGoal,
        child: const Icon(Icons.add),
      ),
    );

  }
}
