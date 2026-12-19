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
  Future<void>openAddGoalScreen() async {
    final newGoal = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddGoalScreen()),
    );

    if (newGoal != null && newGoal is Map<String, dynamic>) {
      setState(() {
        goals.add(newGoal);
      });
    }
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
        onPressed: openAddGoalScreen,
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
//STATIC:Screen for adding a new study goal
class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}
class _AddGoalScreenState extends State<AddGoalScreen> {
  //LOGIC: Controllers holld the input values for the subject and hours fields
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _hoursController = TextEditingController();

  String? _errorMessage;


  void _saveGoal() {
    final subject = _subjectController.text.trim();
    final hoursText = _hoursController.text.trim();
    final hours = int.tryParse(hoursText);

    if (subject.isEmpty){
      setState((){
        _errorMessage ='Please enter a Subject.';
      });
      return;
    }
    if (hours ==null || hours <=0){
      setState((){
        _errorMessage ='Please enter a number of hours greater than 0.';
      });
      return;
    }

    Navigator.pop(context,{'subject':subject, 'hours':hours,'done':false,
    });
  }
  @override
  void dispose() {
    _subjectController.dispose();
    _hoursController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Study Goal')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _subjectController,
              decoration: const InputDecoration(labelText: 'Subject',
              border: OutlineInputBorder(),),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _hoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Hours',
              border: OutlineInputBorder(),),
            
            ),
            if (_errorMessage !=null)
            Text(_errorMessage!,
            style: const TextStyle(color: Colors.red),),
            ElevatedButton(onPressed: _saveGoal, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}