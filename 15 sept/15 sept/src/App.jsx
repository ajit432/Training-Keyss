import { Navigate,Link, Route , Routes } from 'react-router'
// import './App.css'
import { Home } from './Home'
import { About } from './About'
import { Service } from './Service'
import { Navbar } from './Navbar'
import { PageNotFound } from './page404'
import { Collage } from './Collage'
import { Student } from './Student'
import { Section } from './Section'
import { Deaprtment } from './Deaprtment'
import { Details } from './Details'

function App() { 

  return (
    <>
        {/* <Link to="/" > <h1>Home</h1></Link>
        <Link to="/About" > <h1>About</h1></Link>
        <Link to="/Services" > <h1>Services</h1></Link> */}

      <Navbar />
     <Routes>
      {/* <Route path='/' element={ <h1>Hello </h1> } />
      <Route path='/hi' element={ <h1>Hello Hi..................</h1> } /> */}        

      <Route path="/" element={ <Home/> } />
      <Route path="/About" element={ <About/> } />
      <Route path="/Services" element={ <Service/> } />

      <Route path="/collage" element={ <Collage/> } >

      <Route path='Student' element={<Student/>} />
      <Route path='Section' element={<Section/>} />
      <Route path='Deaprtment' element={<Deaprtment/>} />
      <Route path='Details' element={<Details/>} />
      
      
      </Route>
      {/* <Route path="/*" element={ <PageNotFound /> } /> */}
      <Route path="/*" element={ <Navigate to="/" /> } />

     </Routes>
    </>
  )
}

export default App
