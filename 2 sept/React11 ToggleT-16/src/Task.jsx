import { useState } from "react";

export function Task1(){
    let [display , setdisplay] = useState(true)

    let python ="https://imgs.search.brave.com/JWDABcPbCEDxWTvbonFa3bc7XfFjYgyZSNNZoKf2Y3k/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzLzY0Lzc5/L2I5LzY0NzliOTQ0/OGNhYTM4NGM1NGNk/ZWNlYjE1NzhiNWFl/LmpwZw"

    let java = "https://imgs.search.brave.com/5uiwN7jpI1bUnj2sAPWOoLUJfsiCmaPrlWglS3gGf58/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9sb2dv/bG9vay5uZXQvd3At/Y29udGVudC91cGxv/YWRzLzIwMjIvMTEv/SmF2YS1Mb2dvLTIy/NXgxMjcucG5n"

    function handelCode(){
        setdisplay(!display)
    }

    return(
        <div>
            <h1>Task 1</h1>
            <button onClick={handelCode}>Code</button><br /><br /><br /><br />
            {
                display ? <img src={python} alt="python" /> :  <img src={java} alt="java" />
            }
        </div>
    )

}


export  function Task2() {
  const [value, setValue] = useState(1);

  return (
    <div style={{ textAlign: "center", marginTop: "50px" }}>
      <h2>Conditional Rendering Example</h2>

      {/* Buttons to change value */}
      <button onClick={() => setValue(1)}>Show 1</button>
      <button onClick={() => setValue(2)}>Show 2</button>
      <button onClick={() => setValue(3)}>Show 3</button>

      <div style={{ marginTop: "20px", fontSize: "20px" }}>
        {value === 1 && <p>👉 You selected ONE</p>}
        {value === 2 && <p>👉 You selected TWO</p>}
        {value === 3 && <p>👉 You selected THREE</p>}
      </div>
    </div>
  );
}
 
export function GreetMsg(){
    let [role , setRole] = useState("Admin")

    function DisplayMessage(){
        if(role === "Admin"){
            return <h1>Welcome Admin </h1>
        } else if (role === "Emp"){
            return <h1>Welcome Employee </h1>
        } else if (role === "HR"){
            return <h1>Welcome HR </h1>
        } else if (role === "Editor"){
            return <h1>Welcome Editor </h1>
        }else{
             return <h1>Not Found  </h1>
        }
    }


    return(
        <div style={{ textAlign: "center", marginTop: "50px" }}>
            <h2>Role Based Conditional Rendering</h2> 

            <button onClick={() => setRole("Admin")}>Set as Admin</button>
            <button onClick={() => setRole("Emp")}>Set as Employee</button>
            <button onClick={() => setRole("HR")}>Set as HR</button>
            <button onClick={() => setRole("Editor")}>Set as Editor</button>

            <DisplayMessage role={role}/>
        </div>
    )
}
