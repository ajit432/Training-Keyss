import { Link } from "react-router";
import './header.css'
export function Navbar(){
    return(
        <>
        <div className="Header">
            <div className="Leftside">
                <Link className="link" to="/" > <h1>Logo</h1></Link>
            </div>
            <div className="Rightside"> 
            <ul>
                <li>  <Link to="/" className="link"> <h1>Home</h1></Link> </li>
                <li>  <Link to="/About" className="link"> <h1>About</h1></Link> </li>
                <li> <Link to="/Services" className="link"> <h1>Services</h1></Link> </li>
                <li> <Link to="/collage" className="link"> <h1>Collage</h1></Link> </li>
            </ul>        
            </div>
        </div>
        </>
    )
}