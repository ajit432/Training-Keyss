const mongoose1 = require('mongoose')

const userSchema1 =  new mongoose1.Schema({
    name :{type : String , require: true},
    email:{type : String, require : true, unique : true},
    password :{type : String , require : true}
},{timestamps : true});

module.exports = mongoose1.model("User1",userSchema1)