// let div1 =  document.getElementById("div1")
// let btn = document.querySelector("#btn")
// div1.style.display = true

// if(div1.style.display == true ){
//     btn.addEventListener('click',function(){
//         div1.style.display='none' 
//         div1.style.backgroundColor="green"
//         div1.style.display = false
//     })

//     else{
//         btn.addEventListener('click',function(){
//             div1.style.backgroundColor="green"
//             div1.style.display='block' 
//         })
//     }
// }

 

let div1 = document.getElementById("div1");
let btn = document.querySelector("#btn");

// Initially set the display to 'block' if it's not set yet.
if (div1.style.display === "") {
  div1.style.display = 'block';
}

btn.addEventListener('click', function() {
    // Check the current display state and toggle it
    if (div1.style.display === 'block') {
        div1.style.display = 'none'; 
        div1.style.backgroundColor = 'green';
    } else {
        div1.style.display = 'block';
        div1.style.backgroundColor = 'green';
    }
});

