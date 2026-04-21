import 'package:flutter/material.dart';
import 'package:notes_app_subabase/viewmodels/auth_viewmodel.dart';
import 'package:notes_app_subabase/viewmodels/note_viewmodel.dart';
import 'package:notes_app_subabase/views/home_view.dart';
import 'package:notes_app_subabase/views/login_view.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  // Flutter initialization
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://cdvvdidjjuiwskkrqvqh.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNkdnZkaWRqanVpd3Nra3JxdnFoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY3NTYzNTgsImV4cCI6MjA5MjMzMjM1OH0.1bHisMm7Fvg7l-JtQKzX5ikZLAdwSOgrY-OJRrhC4Yo",
  );
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => NoteViewmodel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Notes App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: user == null ? LoginView() : HomeView(),
      ),
    );
  }
}