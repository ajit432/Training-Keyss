export function GridClasses(){
    return(
        <div className="h-screen ">            

            {/* <h1>Condtinal Column build</h1>
            <div className="size-full bg-green-500
                grid grid-cols-1   md:grid-cols-2 gap-2 lg:grid-cols-4
            ">
                <div className="bg-red-300  border border-red-700 "></div>
                <div className="bg-red-300  border border-red-700 "></div>
                <div className="bg-red-300  border border-red-700 "></div>
                <div className="bg-red-300  border border-red-700 "></div>
                <div className="bg-red-300  border border-red-700 "></div>
                <div className="bg-red-300  border border-red-700 "></div>
                <div className="bg-red-300  border border-red-700 "></div>
                
            </div> */}


                <h1>Row span & col Span Column build</h1>
            <div className="  bg-green-500
                grid grid-cols-4 gap-1
            ">
                <div className="bg-red-300 p-10 border border-red-700 col-span-3 ">1</div>
                <div className="bg-red-300 p-10 border border-red-700 ">2</div>
                <div className="bg-red-300 p-10 border border-red-700 row-span-3">3</div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 row-span-3"></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                <div className="bg-red-300 p-10 border border-red-700 "></div>
                 
                
            </div>

        </div>
    )
}