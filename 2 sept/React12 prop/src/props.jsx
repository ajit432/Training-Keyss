export function Proprss({name, age, email, language}){
    return(
        <div>
            <h1>This The React Proprs </h1>
            <h2>Name : {name}</h2>
            <h2>Age : {age}</h2>
            <h2>Email : {email}</h2><hr />

            <h1>Object Pass through by Props </h1>
            <h2>The 1st coding lag is : {language.one}</h2>
            <h2>The 2nd coding lag is : {language.two}</h2>
            <h2>The 3rd coding lag is : {language.three}</h2>
            <h2>The 4th coding lag is : {language.four}</h2>

        </div>
    )
}

export function Proprss2({ language}){
    return(
        <div> 
            <h1>Object Pass through by Props2 </h1>
            <h2>The 1st coding lag is : {language.one}</h2>
            <h2>The 2nd coding lag is : {language.two}</h2>
            <h2>The 3rd coding lag is : {language.three}</h2>
            <h2>The 4th coding lag is : {language.four}</h2>

        </div>
    )
}
 



export function Proprss3({ CollName}){
    return(
        <div> 
            <h1>Array Pass through by Props3 </h1>
            <h2>The 1st   : {CollName[0]}</h2>
            <h2>The 2nd   : {CollName[1]}</h2>
            <h2>The 3rd   : {CollName[2]}</h2>
            <h2>The 4th   : {CollName[3]}</h2>

        </div>
    )
}

export function Student({name}){
    return(
        <div> 
            <h1>btn Pass through by Props3 </h1>
            <h2>The student Name is : {name}</h2>           
        </div>
    )
}
 
 