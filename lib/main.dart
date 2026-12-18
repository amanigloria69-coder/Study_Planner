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
 //LOGIC:calcutate summary values from the goals list
 int get totalHours =>
  goals.fold<int>(0,(sum,goal) => sum +(goal['hours'] as int));
 int get completedGoals =>
 goals.where((goal)=>goal['done']as bool).length;
 int get remainingGoals => goals.length - completedGoals;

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
        // CONNECTION: Display summary cards with calculated values
        Row(
          children: [
            Expanded(child: SummaryCard(title: 'Total Hours', value: totalHours.toString())),
            Expanded(child: SummaryCard(title: 'Completed Goals', value: completedGoals.toString())),
            Expanded(child: SummaryCard(title: 'Remaining Goals', value: remainingGoals.toString())),
          ],
        ),  
        const SizedBox(height: 16),
        const Text('My Study Goals',
        style: TextStyle( fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        
        // CONNECTION: Display each goal from the state list and connect its actions
        Expanded(child: goals.isEmpty
          ? const Center(child: Text('No study goals added yet. Add one using the + button below.'))
          : ListView.builder(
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

//STATIC:reausable card for displaying summary information
class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title,textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        )
      ),
    );
  }
}
