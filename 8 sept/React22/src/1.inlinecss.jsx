export function InlinieCssInReact(){

    const cardStyle ={
        border :"1px solid #cccccc3b",
        width : "200px",
        boxShadow: "1px 2px 3px 0px #cccccc57"
    }
    return(
       <div>
         <h1 style={{color : "red"}}> Inline Css In React </h1>
        <div style={{ display: "flex", flexWrap: "wrap" }} >
             <div style={cardStyle}>
            <img style={{width:"200px"}} src="https://imgs.search.brave.com/YfyNSZIduSszrOd2DIfVpcEZXVPxARydF3-FOuI_1pA/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly93d3cu/dzNzY2hvb2xzLmNv/bS9ob3d0by9pbWdf/YXZhdGFyLnBuZw" alt="" />
            <div style={{padding : "5px "}}>
                <h2>Ajit</h2>
                <h2>SDE 1</h2>
            </div>
         </div>
          <div style={cardStyle}>
            <img style={{width:"200px"}} src="https://imgs.search.brave.com/YfyNSZIduSszrOd2DIfVpcEZXVPxARydF3-FOuI_1pA/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly93d3cu/dzNzY2hvb2xzLmNv/bS9ob3d0by9pbWdf/YXZhdGFyLnBuZw" alt="" />
            <div style={{padding : "5px "}}>
                <h2>Ajit</h2>
                <h2>SDE 1</h2>
            </div>
         </div>
          <div style={cardStyle}>
            <img style={{width:"200px"}} src="https://imgs.search.brave.com/YfyNSZIduSszrOd2DIfVpcEZXVPxARydF3-FOuI_1pA/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly93d3cu/dzNzY2hvb2xzLmNv/bS9ob3d0by9pbWdf/YXZhdGFyLnBuZw" alt="" />
            <div style={{padding : "5px "}}>
                <h2>Ajit</h2>
                <h2>SDE 1</h2>
            </div>
         </div>
          <div style={cardStyle}>
            <img style={{width:"200px"}} src="https://imgs.search.brave.com/YfyNSZIduSszrOd2DIfVpcEZXVPxARydF3-FOuI_1pA/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly93d3cu/dzNzY2hvb2xzLmNv/bS9ob3d0by9pbWdf/YXZhdGFyLnBuZw" alt="" />
            <div style={{padding : "5px "}}>
                <h2>Ajit</h2>
                <h2>SDE 1</h2>
            </div>
         </div>
        </div>
       </div>
    )
}