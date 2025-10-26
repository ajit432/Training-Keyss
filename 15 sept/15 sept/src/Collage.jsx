import { Navigate,Link, Route , Routes, Outlet } from 'react-router'
import { PageNotFound } from './page404'
import './header.css'

export function Collage(){
    return(
        <div> 
            <h1>This is the Collage </h1>
             <ul className='Collage'>
                <li> <Link to="Student" className="link"> <h1>Student</h1></Link> </li>
                <li> <Link to="Section" className="link"> <h1>Section</h1></Link> </li>
                <li> <Link to="Deaprtment" className="link"> <h1>Deaprtment</h1></Link> </li>
                <li> <Link to="Details" className="link"> <h1>Details</h1></Link> </li>
            </ul> 
             <Outlet />
        </div>
    )
}