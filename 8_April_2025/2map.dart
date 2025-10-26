void main(){
Map<String , String> Capitals = {
'India': 'New Delhi',
'USA': 'Washington D.C.',
'Japan': 'Tokyo'
};

//! acessing The Map 
print(Capitals);
// print(Capitals['India']);
// print(Capitals.keys);
// print(Capitals.values);

Map<String,dynamic> user ={
  'name':'Ajit',
  'Age':22,
  "Login status":true
};
print(user);
//! upadate the existing map values 
user['name'] = 'rasmi';
print(user);
//! add the new key and value pair 
user['height'] = 5.9;
print(user);

//! remove the key and value pair 
Capitals.remove('USA');
print(Capitals);
//! remove the all key and value pair 
// Capitals.clear();
print(Capitals);




}