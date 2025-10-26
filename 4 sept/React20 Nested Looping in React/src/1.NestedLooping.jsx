import { Collage } from "./1.1.collageComponent"

export function NestedLooping(){
    let ColleageData =[
        {
            name : "EATM",
            City : "Bhubaneswar",
            Website :"www.eatm.com",
            Student :[
                {
                    name :"Ajit",
                    age :22,
                    email : "Ajit@eatm.com"
                },
                {
                    name :"Rasmi",
                    age :23,
                    email : "Rasmi@eatm.com"
                },
                {
                    name :"Deep",
                    age :24,
                    email : "Deep@eatm.com"
                },
            ]
        },
        {
            name : "GEC",
            City : "Puri",
            Website :"www.GEC.com",
            Student :[
                {
                    name :"Ajit",
                    age :22,
                    email : "Ajit@GEC.com"
                },
                {
                    name :"Rasmi",
                    age :23,
                    email : "Rasmi@GEC.com"
                },
                {
                    name :"Deep",
                    age :24,
                    email : "Deep@GEC.com"
                },
            ]
        },
        {
            name : "GITA",
            City : "Khordha",
            Website :"www.GITA.com",
            Student :[
                {
                    name :"Ajit",
                    age :22,
                    email : "Ajit@GITA.com"
                },
                {
                    name :"Rasmi",
                    age :23,
                    email : "Rasmi@GITA.com"
                },
                {
                    name :"Deep",
                    age :24,
                    email : "Deep@GITA.com"
                },
            ]
        },
    ]

    return(
        <div>
            <h1>Nested Looping in React</h1>
            {
              ColleageData.map((collage, index)=>(
                <div key={index}>
                    {/* <h1>Collage Name : {collage.name} </h1>
                    <ul>
                        <li>
                            <h3>City : {collage.City} </h3>
                        </li>
                        <li>
                            <h3>Website : {collage.Website} </h3>
                        </li>
                    </ul> */}

                    <Collage collage={collage} />
                </div>
              ))  
            }
        </div>
    )
}