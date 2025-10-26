// const User1 = require("../models/User")
const my = require('../models/User')

const getmyuser = async (req , res )=>{
    try{
        const user = await my.find();
        res.json(user);
    }catch(error){
        res.status(500).json({msg : error.msg });
    }
};


const createmyuser = async(req,res)=>{
    try{
        // const user = new my(req.body);
        const user = "ajit";
        await user.save();
        res.status(201).json(user);
    }catch(error){
        res.status(400).json({ msg: error.msg });
    }
}

module.exports = { getmyuser, createmyuser };