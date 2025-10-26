export function LoopInJsxMapFunction(){
    let stdData=[
        {
            roll:1,
            name:"Ajit",
            email:"Ajit@test.com",
            pno : 9861500797
        },
        {
            roll:2,
            name:"Deep",
            email:"Deep@test.com",
            pno : 9861500712
        },
        {
            roll:3,
            name:"Marck",
            email:"Marck@test.com",
            pno : 9861500797
        },
        {
            roll:4,
            name:"Steve",
            email:"Steve@test.com",
            pno : 9861500797
        },
        {
            roll:5,
            name:"Rasmi",
            email:"Rasmi@test.com",
            pno : 9861500797
        },
        {
            roll:6,
            name:"Yusuf",
            email:"Yusuf@test.com",
            pno : 9861500797
        },
        {
            roll:7,
            name:"Namata",
            email:"Namata@test.com",
            pno : 9861500797
        },
        {
            roll:8,
            name:"Khusi",
            email:"Namata@test.com",
            pno : 9861500797
        },
        {
            roll:9,
            name:"Pusi",
            email:"Namata@test.com",
            pno : 9861500797
        },
        
    ]

    return(
        <div>
            <h1>The dymmy data of the Table </h1>
            <table border={"1"}>
                <thead>
                    <tr> 
                            <th>Roll No.</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone Number</th> 
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>2</td>
                        <td>Ajit</td>
                        <td>ajit@test.com</td>
                        <td>1234567890</td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td>Deep</td>
                        <td>Deep@test.com</td>
                        <td>1234567890</td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td>Steve</td>
                        <td>Steve@test.com</td>
                        <td>1234567890</td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td>Namata</td>
                        <td>Namata@test.com</td>
                        <td>1234567890</td>
                    </tr>
                </tbody>
            </table>

            <hr />

            <h2>This is the Loop A array in Map function </h2>

            <table border={"1"}>
                <thead>
                    <tr>
                            <th>Roll No.</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone Number</th> 
                    </tr>
                </thead>
                <tbody>
                    {
                        stdData.map((Student)=>
                        <tr key={Student.roll}>
                            <td>{Student.roll}</td> 
                            <td>{Student.name}</td> 
                            <td>{Student.email}</td> 
                            <td>{Student.pno}</td> 
                        </tr>
                        )
                    }
                </tbody>
            </table>
        </div>
    )
}