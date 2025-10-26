import { useState } from "react"

export function InputByReact(){
    let [username , setval] =useState()
    let [userAge , setAge] =useState()
    let [userEmail , setEmail] =useState()
    return(
        <div>
            <input type="text" placeholder="Enter Your Name" value={username} onChange={(event)=>{setval(event.target.value)}} /> <br /><br />
            <input type="text" placeholder="Enter Your Age" value={userAge} onChange={(event)=>{setAge(event.target.value)}} /> <br /><br />
            <input type="text" placeholder="Enter Your Email" value={userEmail} onChange={(event)=>{setEmail(event.target.value)}} /> <br /><br />

            <button onClick={()=>{setval("") , setAge(""), setEmail("")}}>Clear</button>
            
            <h3>Your Name Is : {username}</h3>
            <h3>Your Age Is : {userAge}</h3>
            <h3>Your Email Is : {userEmail}</h3>

        </div>
    )
}