export function FlexClasses(){
    return(
        <div className="h-screen ">
            {/* <div className="bg-gray-400 size-full
            flex 
            items-center
            justify-around
            ">
                <div className="bg-red-300 size-20">1</div>
                <div className="bg-green-300 size-20">2</div>
                <div className="bg-blue-300 size-20">3</div>
                <div className="bg-yellow-300 size-20">4</div>
            </div> */}

            <div className="size-full bg-green-500
                flex flex-wrap flex-col content-start md:flex-row
            ">
                <div className="bg-red-500 size-32 "></div>
                <div className="bg-blue-500 size-32 "></div>
                <div className="bg-yellow-500 size-32 "></div>
                <div className="bg-violet-500 size-32 "></div>
                <div className="bg-orange-500 size-32 "></div>
                <div className="bg-cyan-500 size-32 "></div>
                <div className="bg-lime-500 size-32 "></div>
                <div className="bg-teal-500 size-32 "></div>
                <div className="bg-fuchsia-500 size-32 "></div>
                <div className="bg-purple-300 size-32 "></div>
            </div>

        </div>
    )
}