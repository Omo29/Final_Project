# Task Manager App

A complete, fully functional Flutter task manager application demonstrating best practices in Flutter development, including clean architecture, proper state management, and comprehensive task management features.

## Project Overview

The Task Manager App is a feature-rich mobile application that allows users to:
- Authenticate with login functionality
- Create, read, update, and delete tasks
- Organize tasks by priority levels (low, medium, high)
- Set and manage task due dates
- Mark tasks as complete/incomplete
- View task statistics and summaries
- Manage user profiles

## Project Structure

```
lib/
├── models/
│   ├── task.dart              # Task data model with JSON serialization
│   └── user.dart              # User data model with JSON serialization
├── services/
│   ├── task_service.dart      # Business logic for task operations
│   └── auth_service.dart      # Business logic for authentication
├── repositories/
│   ├── task_repository.dart   # Data access layer for tasks
│   └── auth_repository.dart   # Data access layer for authentication
├── ui/
│   ├── screens/
│   │   ├── task_list_screen.dart    # Main task list display
│   │   ├── task_form_screen.dart    # Create/edit task form
│   │   └── login_screen.dart        # User login screen
│   └── widgets/
│       └── task_item.dart           # Individual task list item widget
├── config/
│   └── constants.dart         # App-wide constants and themes
└── main.dart                  # Application entry point
```

## Key Features

### 1. Authentication System
- Email-based login with validation
- Secure password handling (minimum 6 characters)
- User profile management
- Session management

### 2. Task Management
- **Create Tasks**: Add new tasks with title, description, due date, and priority
- **Read Tasks**: View all tasks in an organized list format
- **Update Tasks**: Edit existing tasks and modify their details
- **Delete Tasks**: Remove tasks with confirmation dialog
- **Task Status**: Mark tasks as complete/incomplete

### 3. Task Organization
- Priority levels: Low, Medium, High with color-coded indicators
- Due date assignment and tracking
- Overdue task highlighting
- Sorted task lists

### 4. User Interface
- Clean, intuitive design following Material Design principles
- Responsive layouts for different screen sizes
- Real-time statistics dashboard showing task counts
- Empty state messaging
- Loading indicators for async operations

## Technical Implementation

### Architecture
The application follows a clean architecture pattern with clear separation of concerns:
- **Models**: Data structures with JSON serialization support
- **Services**: Business logic and data manipulation
- **Repositories**: Abstraction layer for data access
- **UI Layer**: Screens and widgets for user interaction

### State Management
- Local state management using StatefulWidget
- Form validation with GlobalKey
- Proper disposal of resources (TextEditingController)

### Null Safety
- Full null safety implementation with sound null safety
- Proper use of nullable types (?) and assertions (!)
- Default values for optional parameters

### Error Handling
- Try-catch blocks for operations
- User-friendly error messages via SnackBars
- Form validation with meaningful error messages
- Mounted checks to prevent memory leaks

## Installation & Setup

### Prerequisites
- Flutter SDK 3.0.0 or higher
- Dart 3.0.0 or higher
- Android Studio / Xcode / VS Code with Flutter extension

### Step 1: Clone Repository
```bash
git clone <repository-url>
cd task_manager_app
```

### Step 2: Get Dependencies
```bash
flutter pub get
```

### Step 3: Run the App
```bash
flutter run
```

### Step 4: Build for Release
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## Usage Guide

### Login
1. Launch the app
2. Use demo credentials:
   - Email: `user@example.com`
   - Password: `password123`
3. Click "Login" to proceed to task list

### Create a Task
1. Tap the **+** button (Floating Action Button)
2. Enter task title and description
3. Optionally set due date and priority
4. Tap "Create Task"

### Edit a Task
1. Long press or tap the menu icon on any task
2. Select "Edit"
3. Modify task details
4. Tap "Update Task"

### Delete a Task
1. Long press or tap the menu icon on any task
2. Select "Delete"
3. Confirm deletion in the dialog

### Mark Task as Complete
1. Tap the checkbox next to a task
2. The task will be marked as completed with strikethrough text

### View Statistics
- The dashboard at the top shows:
  - Total Tasks count
  - Completed Tasks count
  - Pending Tasks count

### Logout
1. Tap the menu icon in the app bar
2. Select user name or "Logout"
3. Confirm logout in the dialog

## Validation Rules

### Login/Registration
- Email must be in valid format (contains @ and domain)
- Password minimum 6 characters
- All fields are required

### Task Creation
- Title: Required, minimum 1 character
- Description: Required, minimum 1 character
- Priority: Defaults to "medium"
- Due Date: Optional

## Code Quality Standards

### Naming Conventions
- Classes: PascalCase (e.g., TaskListScreen)
- Variables: camelCase (e.g., currentUser)
- Constants: UPPER_SNAKE_CASE (e.g., APP_NAME)
- Private members: Leading underscore (e.g., _tasks)

### Documentation
- Comprehensive comments on all classes and methods
- Docstring format: `/// Description`
- Inline comments for complex logic

### Best Practices Implemented
- DRY (Don't Repeat Yourself) principle
- SOLID principles
- Proper resource disposal
- Mounted checks for StatefulWidget
- Error handling and user feedback
- Responsive design patterns

## File Descriptions

### Models
- **task.dart**: Task model with CRUD methods and JSON serialization
- **user.dart**: User model with authentication state

### Services
- **task_service.dart**: In-memory task database and operations
- **auth_service.dart**: User authentication and validation

### Repositories
- **task_repository.dart**: Abstraction for task data access
- **auth_repository.dart**: Abstraction for authentication

### Screens
- **login_screen.dart**: Authentication interface with form validation
- **task_list_screen.dart**: Main app screen with task list and statistics
- **task_form_screen.dart**: Form for creating/editing tasks

### Widgets
- **task_item.dart**: Reusable task list item widget with actions

### Configuration
- **constants.dart**: App-wide constants, validation rules, and theme colors

## Sample Data & Demonstration

The app comes pre-configured with demo credentials for immediate testing:
- Email: user@example.com
- Password: password123

Upon login, you can immediately create sample tasks to test all functionality without additional setup.

## Extending the Application

### Adding Backend Integration
1. Replace service methods with API calls
2. Update repositories to handle network requests
3. Add provider or GetX for state management

### Database Integration
1. Add `sqflite` or `hive` dependency
2. Update models with database queries
3. Modify services to persist data locally

### Advanced Features
1. **Notifications**: Add `flutter_local_notifications`
2. **Recurring Tasks**: Add date_time_picker and recurring logic
3. **Task Categories**: Extend Task model with category field
4. **Search/Filter**: Add search functionality to task list
5. **Task Reminders**: Integrate with platform-specific notification APIs

## Troubleshooting

### App Won't Run
- Clean build: `flutter clean`
- Get dependencies: `flutter pub get`
- Run: `flutter run -v` (verbose mode for details)

### Build Errors
- Check Flutter version: `flutter --version`
- Update dependencies: `flutter pub upgrade`
- Review error messages in verbose mode

### Navigation Issues
- Ensure named routes are registered in main.dart
- Check for typos in route names
- Verify widget disposal and proper Navigator usage

## Performance Optimization

- Implemented efficient list rendering with ListView.builder
- Proper widget lifecycle management
- Avoided unnecessary rebuilds with selective setState calls
- Resource cleanup in dispose methods

## Security Considerations

- Password validation (minimum length)
- Email format validation
- Input sanitization (trim() on user inputs)
- Session management on logout
- No hardcoded sensitive data in production

## Testing the Application

### Manual Testing Checklist
- [ ] Login with correct credentials
- [ ] Login with incorrect credentials shows error
- [ ] Create task with all fields
- [ ] Create task with only required fields
- [ ] Edit existing task
- [ ] Delete task with confirmation
- [ ] Mark task as complete/incomplete
- [ ] View task statistics
- [ ] Logout and return to login screen
- [ ] Empty task list message appears

## Future Enhancements

- Cloud synchronization
- Offline task storage
- Push notifications
- Task collaboration features
- Analytics and reporting
- Widget for home screen
- Dark mode support
- Multi-language support
- Cloud backup and restore

## License

This project is provided as-is for educational and development purposes.

## Support

For issues or questions, please refer to the code comments and documentation within each file.

---

**Version**: 1.0.0  
**Last Updated**: 2025  
**Flutter Version**: 3.0.0+
