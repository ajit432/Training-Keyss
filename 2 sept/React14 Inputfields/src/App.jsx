import { useState } from 'react'
import reactLogo from './assets/react.svg'
import viteLogo from '/vite.svg'
import './App.css'
import { InputByReact } from './inputbyreact'

function App() {
  const [count, setCount] = useState(0)

  return (
    <> 
      <h4><b>Get Input field Value</b></h4>
      <InputByReact/>
    </>
  )
}

export default App
