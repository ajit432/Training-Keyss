import 'dart:convert';

void main() {
  var user = {'name': 'Alex', 'age': 30};

  // Convert Dart map to JSON string
  var jsonString = jsonEncode(user); // {"name":"Alex","age":30}
  print(jsonString);

  // Convert JSON string back to Dart map
  var userMap = jsonDecode(jsonString);
  print(userMap['name']); // Alex
}
