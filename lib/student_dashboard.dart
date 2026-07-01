import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              print("Logout clicked");
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Add Subject Clicked!");
        },
        child: const Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            profileHeader(),

            studentInfo(Icons.email, "aldrincongcan@gmail.com"),
            studentInfo(Icons.phone, "+63 901 026 2610"),
            studentInfo(Icons.home, "Davao City"),

            const SizedBox(height: 10),

            const Text(
              "Subjects",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            subjectItem(
              "Mobile App Development",
              "Mr. Smith",
              "Mon/Wed 10:00 - 11:30 AM",
            ),

            subjectItem(
              "Database Systems",
              "Mrs. Garcia",
              "Tue/Thu 1:00 - 2:30 PM",
            ),

            subjectItem(
              "Operating Systems",
              "Dr. Lee",
              "Fri 8:00 - 11:00 AM",
            ),
          ],
        ),
      ),
    );
  }

  Widget profileHeader() {
    return const Card(
      margin: EdgeInsets.symmetric(vertical: 6),
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),
            SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Aj",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text("ID: 545538"),
                Text("BSIT 3RD YEAR"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget studentInfo(IconData icon, String text) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 3,
      child: ListTile(
        leading: Icon(icon),
        title: Text(text),
      ),
    );
  }

  Widget subjectItem(
    String subject,
    String teacher,
    String schedule,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subject,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              teacher,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              schedule,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}