/* Dart code concept, 
how to write a dart statement,
declare variable,
variable scope, local and global variable,
different data types,
create sample code regarding all of above concept and show to trainer.*/


void main(){
print("Sample Code For Core Concept");
//! declare variable
var num = 1; // var is dynamically type it aumatically find which type of data store in the variable
print("$num : is the integer Data type"); 
var str = "Odisha"; // Global scope
print("$str is the String Data type");
int age = 22;
print("$age is My Age" );
greet();

//! list data type 
List <int> homo =[1,2,3,4,5];
print("List With Homogenious :$homo");
var items = ['Pen', 'Pencil', 'Eraser'];     // Inferred as List<String>
print("List Data Type : $items");

List<dynamic> mixed = [1, 'Hello', true];    // heterogenious or  Stores any type
print("List Data Type : $mixed");

//! Map Data Type 
Map<String, int> demo = Map.from({'a': 1, 'b': 2});
print("Map Data Type : $demo");

}
void greet(){
  String message = "Good Day !"; // local Scope
  print(message);
}