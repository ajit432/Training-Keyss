import './App.css'
import { Task1 , Task2, GreetMsg} from './Task'
import { ToggleVariable, ToggleComponet } from './toggle'

function App() { 

  return (
    <> 
      <h1><b>Toggle, Hide & Show in React JS.</b></h1><hr />
      <ToggleVariable/><hr />
      <ToggleComponet/><hr />
      <Task1/><hr />
      <Task2/><hr />
      <GreetMsg/><hr />
    </>
  )
}

export default App
