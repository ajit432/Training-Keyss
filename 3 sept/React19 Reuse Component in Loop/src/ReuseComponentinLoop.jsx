import { Student } from "./std"

export function ReuseComponent(){

     let stdData=[
        {
            roll:1,
            name:"Ajit",
            email:"Ajit@test.com",
            pno : 9861500797
        },
        {
            roll:2,
            name:"Deep",
            email:"Deep@test.com",
            pno : 9861500712
        },
        {
            roll:3,
            name:"Marck",
            email:"Marck@test.com",
            pno : 9861500797
        },
        {
            roll:4,
            name:"Steve",
            email:"Steve@test.com",
            pno : 9861500797
        },
    ]
    return(
        <div>
            <h2>This Is the ReuseComponent</h2>
            {
                stdData.map((student)=>(
                    <div key={student.roll}> 
                        <Student data={student}/>
                    </div>
                ))
            }
            
        </div>
    )
}