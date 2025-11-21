const String appTitle = 'Task Manager App';

// Replace with your Supabase credentials
const String supabaseUrl = 'https://tkwskhvlvcrstslqxzvl.supabase.co';
const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRrd3NraHZsdmNyc3RzbHF4enZsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM2ODA3MjMsImV4cCI6MjA3OTI1NjcyM30.m4Y65FSsws51qc7tHoa4s_-aCFXPGJ6B4YdX0YHBw5g';

class AppConstants {
  AppConstants._();

  static const int titleMinLength = 3;
  static const int titleMaxLength = 120;
  static const int descriptionMaxLength = 1000;

  static const int passwordMinLength = 6;
}
