void main(){
// A List is an ordered collection of items in Dart. You can think of it as an array in other languages. Items are accessed by their index, starting from 0.

List<String> name =['Ajit','deep','Rasmi'];
print(name);
List<int> num =[1,2,3,4,5];
print(num);
List<dynamic> any =['ajit',1,2.5,true];
print("In list is heterogenious : $any");

print("Methods Of LIst");
name.add("Abhi");
print(name);
name.addAll(["Amu","KApila","Biju"]);
print(name);
name.remove("Ajit");
print(name);
print(name.contains("Ajit"));
print(name.contains("Rasmi"));
print(name.isEmpty);
print(name.isNotEmpty);

}