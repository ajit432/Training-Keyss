import { TeacherComponent } from "./2.2Teacher";

export function ClassComponent(){
    return(
        <div style={{backgroundColor : "green" , padding: "5px"}}>
            <h1>This Is the ClassComponent  </h1>
            <TeacherComponent/>
        </div>
    )
}