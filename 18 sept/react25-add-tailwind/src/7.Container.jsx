export function Conatiner() {
  return (
    <div className="h-screen">
      {/* <h1 className="text-5xl font-bold underline bg-pink-300">Conatiner </h1>  */}
      <div className="bg-green-600">
        <ul className="flex justify-end [&>*]:p-4 text-2xl font-bold">
            <li><a href=""></a>Home</li>
            <li><a href=""></a>About</li>
            <li><a href=""></a>services</li>
        </ul>
      </div>
      <div className="bg-pink-600 container mx-auto text-3xl">
         Conatiner Class 
      </div>
      <div className="bg-pink-400 container mx-auto text-3xl">
         Main Page 
      </div>
      <div className="bg-pink-400 container mx-auto text-3xl">
         DashBoard Page 
      </div>

    </div>
  );
}
