import { SubjectComponent } from "./2.3Subject";

export function TeacherComponent(){
    return(
        <div style={{backgroundColor : "red" , padding: "5px"}}>
            <h1>This Is the TeacherComponent  </h1>
            <SubjectComponent/>
        </div>
    )
}