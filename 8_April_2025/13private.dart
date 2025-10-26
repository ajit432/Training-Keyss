class Person {
  String _name;  
  int _age;    

  Person(this._name, this._age);

  void _displayInfo() {  
    print('Name: $_name, Age: $_age');
  }

  void publicMethod() {
    print('Calling private method:');
    _displayInfo();
  }
}

void main(){
  Person obj = Person( "Ajit",22);
  obj.publicMethod();
}
