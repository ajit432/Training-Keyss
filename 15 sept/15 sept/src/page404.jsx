import { Link } from "react-router";

export function PageNotFound(){
    return(
        <>
            <div>
                <h1>Page Not Found</h1>
                <Link to="/" > Go to Home</Link>
            </div>
        </>
    )
}