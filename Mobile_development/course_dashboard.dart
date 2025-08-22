import 'package:flutter/material.dart';

void main() => runApp(CourseDashboardApp());

class CourseDashboardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Dashboard App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = ;
  String _activeTab = 'Home';

  final List<Map<String, dynamic>> courses = [
    {'name': 'Math 101', 'instructor': 'Dr. Smith', 'icon': Icons.calculate},
    {'name': 'Biology', 'instructor': 'Prof. Green', 'icon': Icons.biotech},
    {'name': 'History', 'instructor': 'Ms. Blue', 'icon': Icons.history_edu},
    {'name': 'Physics', 'instructor': 'Dr. Brown', 'icon': Icons.science},
    {'name': 'Art', 'instructor': 'Ms. Red', 'icon': Icons.brush},
  ];

  String _category = 'Science';
  final categories = ['Science', 'Arts', 'Technology'];

  int _studentCount = ;
  bool _isEnlarged = false;

  void _showWelcomeSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Hello, Your Name! Welcome to the Student Info Manager.'),
      ),
    );
  }

  void _confirmExit() async {
    bool? exit = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Exit App'),
        content: Text('Are you sure you want to exit the app?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('No')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text('Yes')),
        ],
      ),
    );
    if (exit == true) {
      Navigator.of(context).pop();
    }
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
      switch (index) {
        case :
          _activeTab = 'Home';
          break;
        case 1:
          _activeTab = 'Courses';
          break;
        case 2:
          _activeTab = 'Profile';
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget bodyContent;

    if (_activeTab == 'Home') {
      bodyContent = SingleChildScrollView(
        child: Column(
          children: [
            // Welcome Dashboard
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text('Your Name',
                      style: TextStyle(
                          fontSize: 24, fontFamily: 'Roboto', fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text('Course: Computer Science', style: TextStyle(fontSize: 20)),
                  SizedBox(height: 10),
                  Text('University: XYZ University', style: TextStyle(fontSize: 20)),
                ],
              ),
            ),
            // Show Alert Button
            ElevatedButton(
              onPressed: _showWelcomeSnackbar,
              child: Text('Show Alert'),
            ),
            SizedBox(height: 20),
            // Student Counter
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => setState(() => _studentCount--),
                  icon: Icon(Icons.remove),
                ),
                Text('$_studentCount', style: TextStyle(fontSize: 24)),
                IconButton(
                  onPressed: () => setState(() => _studentCount++),
                  icon: Icon(Icons.add),
                ),
              ],
            ),
            SizedBox(height: 20),
            // Student Login Form
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: StudentLoginForm(),
            ),
            SizedBox(height: 20),
            // Profile Picture Display
            CircleAvatar(
              radius: 75,
              backgroundImage: NetworkImage(
                  'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?ixlib=rb-4..1&auto=format&fit=crop&w=300&q=80'),
            ),
          ],
        ),
      );
    } else if (_activeTab == 'Courses') {
      bodyContent = Column(
        children: [
          // Course List View
          Expanded(
            child: ListView.builder(
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final course = courses[index];
                return ListTile(
                  leading: Icon(course['icon']),
                  title: Text(course['name']),
                  subtitle: Text('Instructor: ${course['instructor']}'),
                );
              },
            ),
          ),
          Divider(),
          // Course Selection Dropdown
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                DropdownButton<String>(
                  value: _category,
                  onChanged: (newValue) =>
                      setState(() => _category = newValue!),
                  items: categories
                      .map((category) => DropdownMenuItem(
                          value: category, child: Text(category)))
                      .toList(),
                ),
                SizedBox(height: 10),
                Text('Selected Category: $_category'),
                SizedBox(height: 10),
                // Animated Action Button
                GestureDetector(
                  onTap: () =>
                      setState(() => _isEnlarged = !_isEnlarged),
                  child: AnimatedScale(
                    scale: _isEnlarged ? 1.5 : 1.,
                    duration: Duration(milliseconds: 300),
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('Enroll in a Course'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    } else {
      // Profile Tab
      bodyContent = Center(
        child: ElevatedButton(
          onPressed: _confirmExit,
          child: Text('Logout'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_activeTab),
        automaticallyImplyLeading: false,
      ),
      body: bodyContent,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class StudentLoginForm extends StatefulWidget {
  @override
  _StudentLoginFormState createState() => _StudentLoginFormState();
}

class _StudentLoginFormState extends State<StudentLoginForm> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            decoration: InputDecoration(labelText: 'Email'),
            validator: (value) {
              if (value == null || !value.contains('@')) {
                return 'Enter a valid email.';
              }
              return null;
            },
            onSaved: (value) => email = value!,
          ),
          TextFormField(
            decoration: InputDecoration(labelText: 'Password'),
            obscureText: true,
            validator: (value) {
              if (value == null || value.length < 6) {
                return 'Password must be at least 6 characters.';
              }
              return null;
            },
            onSaved: (value) => password = value!,
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _formKey.currentState!.save();
                // Handle login logic here
              }
            },
            child: Text('Login'),
          ),
        ],
      ),
    );
  }
}