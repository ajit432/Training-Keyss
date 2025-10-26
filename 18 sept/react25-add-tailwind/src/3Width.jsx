export function Width(){
    return(
        <div>
            <h1 className="text-5xl font-bold underline bg-pink-300">Learn The Width </h1>
            {/* <div className="bg-green-500"> This is Te div </div>
            <span className="bg-yellow-500">This Is The Span Tag</span> */}

            <div className="bg-green-400  w-350 ">witdh</div>
            <div className="bg-blue-400 max-w-250 w-300 "> max witdh</div>
            <div className="bg-red-200 min-w-80 w-10"> min witdh</div>

            <div className="bg-red-400 w-full">full witdh device</div>
            <div className="bg-green-100 w-1/2">50% witdh device</div>
            <div className="bg-green-200 w-1/3">witdh device</div>
            <div className="bg-green-400 w-1/4">witdh device</div>
            <div className="bg-green-500 w-1/5">witdh device</div>
            <div className="bg-green-600 w-1/6">witdh device</div>


            <div className="bg-blue-200 w-xs ">witdh device</div>
            <div className="bg-blue-400 w-2xl ">witdh device</div>
            <div className="bg-blue-600 w-3xl ">witdh device</div>
            <div className="bg-blue-800 w-4xl ">witdh device</div>


            <div className="bg-blue-600 w-[10px] hover:w-[400px] hover:cursor-pointer ">hello</div>


            <div className="bg-red-600 w-full max-w-400 "> Test</div>
            <div className="bg-blue-600 w-1/5 min-w-400 "> Test</div>

             
        </div>
    )
}