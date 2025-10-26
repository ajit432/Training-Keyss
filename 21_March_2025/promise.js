// ! Promise 
// let promise = new Promise((resolve,reject)=>{
// console.log("I am a Promise");
// resolve("Done Your Program Run Sucess Fully") // resolve function call automatically
// // reject(" error in your programm") // reject function call automatically
// })
// console.log(promise); //resolve> [[PromiseResult]] : "Done Your Program Run Sucess Fully"


// =============================================================================


//! create a promise 
// function getData(DataId,getNextData){
//     return new Promise((resolve,reject) =>{
//         setTimeout(() => {
//             console.log("Data",DataId);
//             resolve('Successfull')
//             if(getNextData){
//                 getNextData()
//             }
//         }, 9000);
//     })
// }



// ===========================================================



//! work with promise Then and Catch Block 


const getPromise = ()=>{
   return  new Promise((resolve,reject)=>{
        console.log("I am a Promise");
        // resolve("Done Your Program Run Sucess Fully") 
        reject(" error in your programm")  
        })
}
 
let promise = getPromise();
promise.then((res)=>{
    console.log('Succesfull',res) 
})
promise.catch((err)=>{
    console.log('Reject Promise',err) 
})
    