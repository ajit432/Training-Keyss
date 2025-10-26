export function Position() {
  return (
    <div className="h-screen">
      {/* <h1 className="text-5xl font-bold underline bg-pink-300">Position  absolute, relative , fixed </h1>  */}

      {/* <div className="bg-green-400 size-70 absolute bottom-0 right-0"></div>
            <div className="bg-blue-400 size-70 absolute top-0 right-0"></div>
            <div className="bg-pink-400 size-70 absolute top-0 left-0"></div>
            <div className="bg-yellow-400 size-70 absolute bottom-0 left-0"></div> */}

      <div className="bg-red-950 size-150 relative ">
        <div className="bg-green-400 size-45 absolute bottom-0 right-0"></div>
        <div className="bg-blue-400 size-45 absolute top-0 right-0"></div>
        <div className="bg-pink-400 size-45 absolute top-0 left-0"></div>
        <div className="bg-yellow-400 size-45 absolute bottom-0 left-0"></div>
      </div>


      <div className="bg-blue-700 size-150  ">
        <h1 className="bg-gray-500 text-white fixed z-1">I am Fixed Postion </h1>
      </div>

      <div className="bg-pink-600 size-150 relative ">
        <div className="bg-yellow-400 size-45 absolute inset-50"></div>
      </div>
    </div>
  );
}
