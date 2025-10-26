class Persons {
  var name;
  var age;

  Person(String name, int age) {
    this.name = name; // 'this.name' refers to the property, 'name' is the constructor parameter
    this.age = age;
  }

  void introduce() {
    print('Hi, I am ${this.name} and I am ${this.age} years old.');
  }
}

void main(){
  Persons obj =Persons();
  obj.Person('Ajit', 22);
  obj.introduce();

}
