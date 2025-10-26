// function GetData(DataId){
//     // after 2s data show in console 
//     setTimeout(() => {
//         console.log(DataId); 
//     },2000); 
// }

// GetData(1)
// GetData(2)
// GetData(3)


// ======================================================


 function GetData(DataId, getNextData){
    setTimeout(()=>{
        console.log("Data",DataId);
        if(getNextData){
            getNextData();
        }
    },2000)
    
 }
//  callback hell 
 GetData(1,()=>{
    GetData(2,()=>{
        GetData(3)
    });
 })
 


//  ===============================================================================



