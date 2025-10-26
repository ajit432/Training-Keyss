export function Student({data}){
    return(
        <div style={{color:"green", padding:"2px", border:"1px solid black" , borderRadius:"20px", margin:"20px", width:"400px"}}>
            <h2>Student Roll no : {data.roll}</h2> 
            <h2>Student name : {data.name}</h2> 
            <h2>Student email : {data.email}</h2> 
            <h2>Student pno : {data.pno}</h2> 
        </div>
    )
}