import 'package:flutter/material.dart';

import 'package:flutter_test/flutter_test.dart';



import 'package:congcan_labexam/student_dashboard.dart';



void main() {

 testWidgets('Student Dashboard loads', (WidgetTester tester) async {

  await tester.pumpWidget(

   const MaterialApp(

    home: StudentDashboard(),

   ),

  );



  expect(find.text('Student Dashboard'), findsOneWidget);

  expect(find.byType(FloatingActionButton), findsOneWidget);

 });

}