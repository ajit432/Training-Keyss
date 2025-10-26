import './App.css'
import {Withoutjsx, Withoutjsx2, Withoutjsx3} from './withoutjsx' 

function App() { 
let name = 'Ajit'
let x = 3;
let y = 4;
  return (
    <>
        <h1>JSX in React</h1>
        <h3>Welcome to {name}</h3>
        <h4>Here x = {x} & y = {y} </h4>
        <h4> x+y = {x+y} </h4>
        <h4> x-y = {x-y} </h4>
        <h4> x*y = { x*y } </h4>
        <h4> x/y = { x/y} </h4>
        <button onClick={() => alert(`Welcome ${name}`)}>Click</button>
       <Withoutjsx/>
       <Withoutjsx2/>
       <Withoutjsx3/>
    </>
  )
}

export default App
