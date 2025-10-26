export function AnimationwithAnimateclasses (){
    return(
        <div>
            <h1 className="text-2xl m-5 underline">Animation with animate classes</h1>

            <h1 className="text-2xl m-5 underline mb-10">1.Animaton bounce </h1>
            <div className="bg-red-600 ml-10 size-20 rounded-full animate-bounce  "></div><hr />


            <h1 className="text-2xl m-5 underline mb-30">2.Animaton Spin </h1>
            <div className="bg-red-600 ml-10 w-32 h-1  rounded-full animate-spin  "></div><hr />

            <img className="size-50 animate-spin mt-30 ml-10 rounded-full" src="Monkey.jpg" alt="Hi Hi ......."  /> <hr />

             <h1 className="text-2xl m-5 underline mb-10">3.Animaton Ping </h1>
            <div className="bg-red-600 ml-10 size-20 rounded-full animate-ping  "></div><hr /> 

             <h1 className="text-2xl m-5 underline mb-10">4.Animaton pulse </h1>
            <div className="bg-red-600 ml-10 size-20 rounded-full animate-pulse  "></div><hr /> 
            <img className="size-50 animate-pulse mt-30 ml-10 rounded-full" src="Monkey.jpg" alt="Hi Hi ......."  /> <hr />
        </div>
    )
}