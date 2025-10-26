// Global variable
String appName = 'Global variable';

void main() {
  // Local variables
  var userName = 'Ajit';             // Dart infers String
  int userAge = 22;                   // Explicit int
  double userHeight = 5.9;            // Decimal value
  bool isLoggedIn = true;            // true or false

  final String country = 'Indian'; // Fixed after assigned
  const double pi = 3.1415;          // Compile-time constant

  List<String> hobbies = ['Reading', 'sleeping', 'Traveling']; // List of strings
  Map<String, dynamic> user = {
    'name': userName,
    'age': userAge,
    'loggedIn': isLoggedIn
  };

  print('Welcome to $appName');  // Using global variable
  print('User: $userName, Age: $userAge, Height: $userHeight');
  print('From: $country');
  print('Value of PI: $pi');
  print('Hobbies: $hobbies');
  print('User Info: $user');
}


// out put 
// Welcome to Global variable
// User: Ajit, Age: 22, Height: 5.9
// From: Indian
// Value of PI: 3.1415
// Hobbies: [Reading, sleeping, Traveling]
// User Info: {name: ajit, age: 22, loggedIn: true}