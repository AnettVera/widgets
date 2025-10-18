import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/notes_view_model.dart';
import 'views/notes_page.dart';


void main() {
  runApp(const MainApp());
}


class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NotesViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Notas MVVM',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          scaffoldBackgroundColor: const Color(0xFFF7F9FA),
          cardTheme: CardThemeData(
            color: Colors.white,
            elevation: 1.5,
            shadowColor: Colors.black12,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        home: const NotesPage(), 
      ),
    );
  }
}