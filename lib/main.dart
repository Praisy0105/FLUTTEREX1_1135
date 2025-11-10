
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Online Course App with Form (Exercise 4: Interactivity & Input)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Online Course App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

/// Course model
class Course {
  final String title;
  final String instructor;

  const Course({required this.title, required this.instructor});
}

/// Home Page with button to navigate to form
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Course> courses = const [
    Course(title: "Flutter for Beginners", instructor: "Angela Yu"),
    Course(title: "Clean Architecture in Flutter", instructor: "Robert Martin"),
    Course(title: "Data Science with Python", instructor: "Sarah Lee"),
    Course(title: "UI/UX Design Fundamentals", instructor: "David Brown"),
    Course(title: "Machine Learning Essentials", instructor: "Emma Davis"),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Online Course App"),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Available Courses",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: courses.length,
                itemBuilder: (context, index) {
                  final course = courses[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: const Icon(Icons.school, color: Colors.teal),
                      title: Text(course.title),
                      subtitle: Text("Instructor: ${course.instructor}"),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => CourseEnquiryForm(courses: courses)),
                  );
                },
                icon: const Icon(Icons.edit_note),
                label: const Text("Enroll / Enquiry Form"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// StatefulWidget: Course Enquiry Form
class CourseEnquiryForm extends StatefulWidget {
  final List<Course> courses;
  const CourseEnquiryForm({super.key, required this.courses});

  @override
  State<CourseEnquiryForm> createState() => _CourseEnquiryFormState();
}

class _CourseEnquiryFormState extends State<CourseEnquiryForm> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  String? _selectedCourse;
  String _confirmationMessage = "";

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _confirmationMessage =
            "Thank you, ${_nameController.text}!\nYou enrolled for $_selectedCourse.";
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Form submitted for $_selectedCourse")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Course Enquiry Form"),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Full Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    (value == null || value.isEmpty) ? "Enter your name" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: "Email Address",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter your email";
                  }
                  if (!value.contains("@")) {
                    return "Enter a valid email";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Select Course",
                  border: OutlineInputBorder(),
                ),
                items: widget.courses
                    .map((course) => DropdownMenuItem(
                          value: course.title,
                          child: Text(course.title),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCourse = value;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select a course" : null,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _submitForm,
                child: const Text("Submit"),
              ),
              const SizedBox(height: 20),
              if (_confirmationMessage.isNotEmpty)
                Center(
                  child: Text(
                    _confirmationMessage,
                    style: TextStyle(
                      fontSize: 16,
                      color: scheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

