import 'package:flutter/material.dart';
import 'package:reminder_app/pages/welcome_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://zysluarzrcwyvcvbmgdo.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inp5c2x1YXJ6cmN3eXZjdmJtZ2RvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTcxMzg2MjEsImV4cCI6MjA3MjcxNDYyMX0.cTCCHfeuUevDFcvn4pFxhuhEskUtyyIa70Adr3LhI7I",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reminder App',
      home: const WelcomePage(),
    );
  }
}
