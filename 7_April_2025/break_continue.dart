void main(){
    print("This is the Break");
  for (var i = 0; i < 5; i++) {
    if(i == 3){
      break;
    }
    print("The Value of i :$i");
  }
    print("This is the Continue");
    for (var j= 0; j < 9; j++) {
        if (j == 5){
          continue ;
        }      
        print("The value of j : $j");
    }
}