import { useState } from 'react'
import './App.css'
import { Proprss , Proprss2, Proprss3, Student} from './props'

function App() { 
  let Name ="Ajit"
  let Age=22
  let Email="Ajit@test.com"

  let collage = ['EATM', "GEC","REC","GITA","ITR"]

  let [stdname , setstdname]=useState( )


  let lagobj={
    one : "Python1",
    two :"java1",
    three :"html1",
    four :"css1",
  }
  
  let lagobj2={
    one : "Python2",
    two :"java2",
    three :"html2",
    four :"css2",
  }


   let lagobj3={
    one : "Python23",
    two :"java23",
    three :"html23",
    four :"css23",
  }

  return (
    <>
      <h1>Proprs</h1><hr />
      <button onClick={()=>setstdname("Ajit")}>Update Student</button>
      { stdname &&  <Student name={stdname} />} <hr />


      <Proprss3 CollName ={collage}  /> <hr />
      <Proprss3 CollName ={collage[0]}  /> <hr />
      <Proprss name ={Name} age={Age} email={Email} language ={lagobj} /> <hr />
      <Proprss2  language ={lagobj} />  <hr />
      <Proprss2  language ={lagobj2} /><hr />
      <Proprss2  language ={lagobj3} /><hr />
    </>
  )
}

export default App
