import { useState } from "react"

export function ControlledComponent(){
    let [userName , setusername] = useState()
    let [userEmail , setemail] = useState()
    let [Password , setpassword] = useState()
    return(
        <div>
            <form action="" method="get">
                <input type="text" placeholder="Enter Your Name" value={userName} onChange={(e)=>{setusername(e.target.value)}} /> <br /><br />
                <input type="text" placeholder="Enter Your Email" value={userEmail} onChange={(e)=>{setemail(e.target.value)}} /> <br /><br />
                <input type="text" placeholder="Enter Your Password" value={Password} onChange={(event)=>{setpassword(event.target.value)}} /> <br /><br />

                <button>Submit</button><br /> <br /> 
                <button onClick={()=>{setusername("");setemail("");setpassword("")}}>Clear The Form </button>

                <h2>The User Name is : {userName}</h2>
                <h2>The User Email is : {userEmail}</h2>
                <h2>The User Password is : {Password}</h2>
            </form>
        </div>
    )
}