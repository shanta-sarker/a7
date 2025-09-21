import 'package:flutter/material.dart';
import '../db/class_db.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ClassDatabase db = ClassDatabase();
  List classes = [];

  @override
  void initState() {
    super.initState();
    fetchClasses();
  }

  // Fetch classes from Supabase
  void fetchClasses() async {
    final data = await db.getClasses();
    setState(() {
      classes = data;
    });
  }

  // Add or Edit class (dialog)
  void addOrEditClass([Map<String, dynamic>? classData, int? index]) {
    final subjectController = TextEditingController(
      text: classData?['subject'] ?? '',
    );
    final dayController = TextEditingController(text: classData?['day'] ?? '');
    final timeController = TextEditingController(
      text: classData?['time'] ?? '',
    );

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text(classData == null ? "Add New Class" : "Edit Class"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: subjectController,
                  decoration: const InputDecoration(labelText: "Subject"),
                ),
                TextField(
                  controller: dayController,
                  decoration: const InputDecoration(labelText: "Day"),
                ),
                TextField(
                  controller: timeController,
                  decoration: const InputDecoration(labelText: "Time"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                final subject = subjectController.text.trim();
                final day = dayController.text.trim();
                final time = timeController.text.trim();

                if (subject.isEmpty || day.isEmpty || time.isEmpty) return;

                if (classData == null) {
                  await db.createClass(subject, day, time);
                } else {}

                fetchClasses();
                Navigator.pop(ctx);
              },
              child: Text(classData == null ? "Add" : "Update"),
            ),
          ],
        );
      },
    );
  }

  void deleteClass(int index) {
    setState(() {
      classes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Classes"), centerTitle: true),
      body: classes.isEmpty
          ? const Center(
              child: Text(
                "No classes yet.\nPress + to add one.",
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              itemCount: classes.length,
              itemBuilder: (ctx, index) {
                final c = classes[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    title: Text(
                      c['subject'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("${c['day']} - ${c['time']}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => addOrEditClass(c, index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteClass(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => addOrEditClass(),
        label: const Text("Add Class"),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
