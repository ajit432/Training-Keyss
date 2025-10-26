export function BackgroundClasses(){
    return(
        <>
        {/* <div className="bg-green-400 h-100" style={{backgroundImage:"url(https://imgs.search.brave.com/dL3jgaDoXAJt6937tkMjvxxsu4yX6_xTpM8rgU_ADQQ/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly93YWxs/cGFwZXJjYXZlLmNv/bS93cC93cDEwNTIz/OTI3LmpwZw)"}}>
            type One add the image 
        </div> */}

        <div className="bg-green-400 h-100 bg-[url(https://imgs.search.brave.com/dL3jgaDoXAJt6937tkMjvxxsu4yX6_xTpM8rgU_ADQQ/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly93YWxs/cGFwZXJjYXZlLmNv/bS93cC93cDEwNTIz/OTI3LmpwZw)] bg-no-repeat bg-center bg-contain ">
            type Two add the image 
        </div>

            <div className="size-96 m-1 bg-gradient-to-t bg-blue-500 from-red-500">1.Background Classes gradient color Top to Bottom </div>
            <div className="size-96 m-1 bg-gradient-to-b bg-blue-500 from-red-500">2.Background Classes gradient color Bottom to Top </div>
            <div className="size-96 m-1 bg-gradient-to-l bg-blue-500 from-red-500">3.Background Classes gradient color left to Right </div>
            <div className="size-96 m-1 bg-gradient-to-r bg-blue-500 from-red-500">4.Background Classes gradient color Right to left </div>


            <div className="size-96 m-1 bg-gradient-to-tr bg-blue-500 from-red-500">i.Background Classes gradient color Top-right  to Bottom-right </div> 
            <div className="size-96 m-1 bg-gradient-to-br bg-blue-500 from-red-500">ii.Background Classes gradient color Bottom-right  to Top-right </div> 

            <div className="size-96 m-1 bg-gradient-to-tl bg-blue-500 from-red-500">iii.Background Classes gradient color Top-left  to Bottom-left </div> 
            <div className="size-96 m-1 bg-gradient-to-bl bg-blue-500 from-red-500">iv.Background Classes gradient color Bottom-left  to Top-left </div> 





            <div className="size-96 m-10  shadow-black shadow-2xl"> 1. Background Classes Outer Shadow </div> 
            <div className="size-96 m-10  shadow-black shadow-inner  "> 2. Background Classes Inner Shadow </div> 


        </>
    )
}