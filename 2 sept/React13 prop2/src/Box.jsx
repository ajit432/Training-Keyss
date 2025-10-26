export function BoxComponent({children, color = "green"}){
    return(
        <div style={{color:color, border: "2px solid green "}}>
            {children}
        </div>
    )
}