import './App.css'
import { BoxComponent } from './Box'
import { Deaflutprop } from './defalutprops'

function App() { 
  return (
    <>
      <h1><b>Defalut Props</b></h1>
      <Deaflutprop name="Ajit" />
      <Deaflutprop name="Sam" />
      <Deaflutprop  /><hr /> 

      <h3><b>children Props</b></h3>
      <BoxComponent color="orange">
      <h1>Hello Ajit</h1>
      </BoxComponent>  <hr />

      <BoxComponent>
      <h1>Hello Anil</h1>
      <h4 style={{color :"red"}}>Whats Up?</h4>
      </BoxComponent>  <hr />


    </>
  )
}

export default App
