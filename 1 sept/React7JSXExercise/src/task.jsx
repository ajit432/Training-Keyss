export function Task(){
    function Tap(){
         alert("This Is The Coding List")
    }
    return(
        <div>
            <h1>Task On The JSX </h1>
            <img class="Photo"  src="https://imgs.search.brave.com/Y9rB50Q28AXNal575l7R68p3U9DfY2Dm4CQdj2E74FY/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly90NC5m/dGNkbi5uZXQvanBn/LzE1LzcwLzk0LzI5/LzM2MF9GXzE1NzA5/NDI5OTlfSmpjSWs0/RXIzVFBxQkNMaFBr/Y3dXYTNXUXpXSkc1/YXUuanBn" alt="" />
            <ul type="none">
                <li>Python</li>
                <li>Django</li>
                <li>Numpy</li>
                <li>Pandas</li>
            </ul>
            <button onClick={Tap}>Click</button>
        </div>
    )
}