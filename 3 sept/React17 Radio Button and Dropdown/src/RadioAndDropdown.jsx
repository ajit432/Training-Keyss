import { useState } from "react"

export function RadioButton(){

    let [gender , setgender] = useState('male')

    return(
        <div>
            <h2>This Is The Only For Radio Btn</h2>
            <h2>Select Your Gender</h2>



            {/* checked={gender == "male"} this is used for the set the defalut value selected  */}
            <input type="radio" name="gender" id="male" value="male" onChange={(ev)=>{setgender(ev.target.value)}} checked={gender == "male"} />
            <label htmlFor="male">Male</label> <br /><br />

            <input type="radio" name="gender" id="female" value="female" onChange={(ev)=>{setgender(ev.target.value)}} checked={gender == "female"} />
            <label htmlFor="female">Female</label> <br /><br />

            <h2>Your Gender Is : {gender}</h2>
        </div>
    )
}


export function Dropdown(){
    let [city , setcity] = useState("Bhubaneswar")
    return(
        <div>
            <h2>This Is The Only For Dropdown</h2>
            <h2><b>Select Your City</b></h2>
            {/* defaultValue={city} this is used to set the defalut value  */}
            <select defaultValue={city} onChange={(ev)=>setcity(ev.target.value)}>
                <option value="Bhubaneswar">Bhubaneswar</option>
                <option value="Puri">Puri</option>
                <option value="Delhi">Delhi</option>
                <option value="Kurukhestra">Kurukhestra</option>
            </select>
            <h2>Your Selected City is : {city}</h2>
            
        </div>
    )
}