import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:task_manager_app/config/constants.dart';
import 'package:task_manager_app/repositories/auth_repository.dart';
import 'package:task_manager_app/repositories/task_repository.dart';
import 'package:task_manager_app/services/auth_service.dart';
import 'package:task_manager_app/services/task_service.dart';
import 'package:task_manager_app/ui/screens/login_screen.dart';
import 'package:task_manager_app/ui/screens/task_list_screen.dart';
import 'package:task_manager_app/ui/screens/task_form_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url:'https://tkwskhvlvcrstslqxzvl.supabase.co',
    anonKey:'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRrd3NraHZsdmNyc3RzbHF4enZsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM2ODA3MjMsImV4cCI6MjA3OTI1NjcyM30.m4Y65FSsws51qc7tHoa4s_-aCFXPGJ6B4YdX0YHBw5g' ,
  );
    runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatefulWidget {
  const TaskManagerApp({Key? key}) : super(key: key);

  @override
  State<TaskManagerApp> createState() => _TaskManagerAppState();
}

class _TaskManagerAppState extends State<TaskManagerApp> {
  late final AuthService _authService;
  late final TaskService _taskService;
  late final AuthRepository _authRepository;
  late final TaskRepository _taskRepository;

  @override
  void initState() {
    super.initState();
    _authService = AuthService();
    _taskService = TaskService();
    _authRepository = AuthRepository(_authService);
    _taskRepository = TaskRepository(_taskService);

    _taskService.seedSampleData();
  }

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF5E35B1); // Deep purple accent
    final scheme = ColorScheme.fromSeed(seedColor: seed);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      theme: ThemeData(
        colorScheme: scheme,
        useMaterial3: true,
        scaffoldBackgroundColor: scheme.background,
        appBarTheme: AppBarTheme(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: scheme.primary,
            foregroundColor: scheme.onPrimary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: scheme.surface,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: scheme.secondary,
          contentTextStyle: TextStyle(color: scheme.onSecondary),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(authRepository: _authRepository),
        '/tasks': (context) => TaskListScreen(
              authRepository: _authRepository,
              taskRepository: _taskRepository,
            ),
        '/task_form': (context) => TaskFormScreen(
              taskRepository: _taskRepository,
            ),
      },
    );
  }
}
