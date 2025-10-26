import { useEffect } from "react";

export function MethosOfHookLifeCycle({count}){

    function MountTime(){
        console.log("Mount Time Methods");
    }

    useEffect(()=>{
        MountTime()
    },[])


    function UpdatingTime(){
        console.log("Updating  Time Methods");
    }

    useEffect(()=>{
        UpdatingTime()
    },[count])


    function UnMountTime(){
        console.log("This is the Unmount Time Call");
    }

    useEffect(()=>{
        return ()=>{
            UnMountTime()
        }
    },[])

    return(
        <div>
            <h1>Hello</h1>
        </div>
    )
}