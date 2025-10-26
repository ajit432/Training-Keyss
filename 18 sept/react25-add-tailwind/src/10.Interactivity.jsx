export function InteractivityClasses(){
    return(
       <>
       <h1 className="text-3xl font-bold underline">Interactivity Classes In Tailwind hover,focus ,active</h1>
            <button className="bg-blue-400 m-1 rounded-sm text-2xl">Click Me </button>
            <button className="bg-blue-400 m-1 rounded-sm text-2xl hover:bg-blue-700">Click Me hover </button>
            <button className="bg-blue-400 m-1 rounded-sm text-2xl focus:bg-green-700">Click Me focus </button>
            <button className="bg-blue-400 m-1 rounded-sm text-2xl active:bg-red-700">Click Me active</button>

            <button className="bg-blue-400 m-1 rounded-sm text-2xl
             hover:bg-blue-700
              focus:bg-green-700
            active:bg-red-700">Click Me all  </button>

            <div>
                <a className="group"  >
                    <h1 className="bg-red-600 group-hover:bg-green-600 hover:text-white">Heading Click</h1>
                    <h1 className="bg-blue-600 group-hover:bg-green-600 hover:text-white">Para Click </h1>
                </a>
            </div>
       </>
    )
}