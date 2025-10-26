export function TransitionTransform (){
    return(
        <div>
            <h1 className="text-2xl m-5 underline">1.Transition With  duration </h1>
            <button className="bg-blue-500 m-5 px-5 rounded hover:bg-green-400 ">Button 1 </button>
            <button className="bg-blue-500 m-5 px-5 rounded hover:bg-green-400 transition duration-1000 cursor-pointer">Button 2</button>

            <h1 className="text-2xl m-5 underline">2.opacity Animation </h1>
            <button className="bg-blue-500 m-5 px-5 rounded hover:opacity-5 transition duration-1000 cursor-pointer">Button 3 </button><br />

            <h1 className="text-2xl m-5 underline">3.Rotate Animation </h1>
            <button className="bg-blue-500 m-5 px-5 rounded hover:rotate-45 transition duration-1000  cursor-pointer">Button 4 </button>

            <h1 className="text-2xl m-5 underline">4.scale Animation </h1>
            <button className="bg-blue-500 m-5 px-5 rounded hover:scale-45 transition duration-1000  cursor-pointer">Button 5 </button>
            <button className="bg-blue-500 m-5 px-5 rounded hover:scale-140 transition duration-1000  cursor-pointer">Button 6 </button>
            <button className="bg-blue-500 m-5 px-5 rounded hover:scale-x-140 transition duration-1000  cursor-pointer">Button 7 </button>
            <button className="bg-blue-500 m-5 px-5 rounded hover:scale-y-140 transition duration-1000  cursor-pointer">Button 8 </button>
            <button className="bg-blue-500 m-5 px-5 rounded hover:scale-y-40 hover:scale-x-140 transition duration-1000  cursor-pointer">Button 9 </button>

            <h1 className="text-2xl m-5 underline">5.Animation With Image </h1>
            <img className="cursor-pointer m-10 hover:scale-50 hover:rotate-360 transition duration-1000" src="Monkey.jpg" alt="Hi Hi ......."  />





        </div>
    )
}