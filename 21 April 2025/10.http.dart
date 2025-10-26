import 'package:http/http.dart' as http;

void main() async {
  var url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');

  var response = await http.get(url);

  if (response.statusCode == 200) {
    print('Success!');
    print(response.body);
  } else {
    print('Failed with status: ${response.statusCode}');
  }
}
