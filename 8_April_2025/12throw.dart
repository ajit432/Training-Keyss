void main(){
  try{
    numcheck(123);
  }
  catch(e){
    print(e);
  }
}

void numcheck( var n ){
  if (n.toString().length == 5){
    print('Valid Number.......');
  }
  else{
    throw FormatException();
  }
}