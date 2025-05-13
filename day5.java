//! day 5 (7/03/2025)
// ***************************************************************************************************************
    //! Task=13:3h: What is exception? learn in deeply about different type of exeption generated in code execution.
    //! Task=14:2h: What is try-catch blok, how to use it and how it work to handle exception in code."
    //! Task=15:2h: What is Finally block, what the purpose to use it in exception handling.
    //! Task=16:1h: What is the difference between "throw" and "throws"?
// ***************************************************************************************************************
//! exception
//? ============

 //? 1.ArithmeticException   
 // class day5{
       //     public static void main(String [] args){
           //         try{
            //             int res = 10/0;
            //         } catch(Exception a){
                //             // System.out.println("Error: Zero can not divided " + e);
                //             System.out.println(a);
                //         }finally{
                    //             System.out.println("This is Final Block");
                    //         }
                       //     }
                    // }   

//?  2.NullPointException   
// class day5{
//     public static void main(String[] args) {
//         String str = null;
//         System.out.println(str);
//         try{
//             System.out.println(str.toUpperCase());
//         }
//         catch(Exception e){
//             System.out.println("Exception handel Because Null We cant convert upper Case");
//         }
//     }
// }



//? 3.Number Format Exception
//todo case 1 if exception in try block
 
// class day5{
//     public static void main(String[] args) {
//         try{
//             String str = "ajit";
//             int a = Integer.parseInt(str);
//             System.out.println(a);
//         }
//         catch(NumberFormatException e){
//             System.out.println(e);
//             System.out.println("We can convert a string into intger");
//         }
//    
//             System.out.println(" Yea Toh Chalega Hamesha ");
//     }
// }
// op = java.lang.NumberFormatException: For input string: "ajit"
//       We can convert a string into intger

//todo    case 2 if exception  not in try block 
// class day5{
//     public static void main(String[] args) {
//         try{
//             String str = "122";
//             int a = Integer.parseInt(str);
//             System.out.println(a);
//         }
//         catch(NumberFormatException e){
//             System.out.println(e);
//             System.out.println("We can convert a string into intger");
//         }
//        System.out.println(" Yea Toh Chalega Hamesha ");
//     }
// }

// out put= 122
//  Yea Toh Chalega Hamesha


//todo case 3   if exception in try block but in catch block exception type is wrong it perform like abnormal termination
// class day5{
//     public static void main(String[] args) {
//         try{
//             String str = "abc";
//             int a = Integer.parseInt(str);
//             System.out.println(a);
//         }
//         catch( ArithmeticException e){
//             System.out.println(e);
//             System.out.println("We can convert a string into intger");
//         }
//        System.out.println(" Yea Toh Chalega Hamesha ");
//     }
// }

// out put = error (Abnoraml Terminations)
//? ***************************************************************************************************************


 //? try , catch , finally  

// eg ++
//todo case 1 no Exception in Code

// class day5{
//     public static void main(String[] args) {
//         try{
//             System.out.println("Statement 1 ji");
//             int a=10,b=2,c;
//             c=a/b;
//             System.out.println("Statement 2 Result is a/b "  + c);
//             System.out.println("Statement 3 Ji");
//         }
//         catch(ArithmeticException a){
//             System.out.println("Statement 4 We can not divied zero");
//         }
//         finally{
//             System.out.println("Statement 5 This is Final Block It always Executed is excpection is or not");
//         }
//         System.out.println("Statement 6 Main Method Is END............");
//     }
// }
// out put Statement 1 ji
// Statement 2 Result is a/b 5
// Statement 3 Ji
// Statement 5 This is Final Block It always Executed is excpection is or not
// Statement 6 Main Method Is END............

//todo case 2   Exception in try st2

// class day5{
//     public static void main(String[] args) {
//         try{
//             System.out.println("Statement 1 ji");
//             int a=10,b=0,c;
//             c=a/b;
//             System.out.println("Statement 2 Result is a/b "  + c);
//             System.out.println("Statement 3 Ji");
//         }
//         catch(ArithmeticException a){
//             System.out.println("Statement 4 We can not divied zero");
//         }
//         finally{
//             System.out.println("Statement 5 This is Final Block It always Executed is excpection is or not");
//         }
//         System.out.println("Statement 6 Main Method Is END............");
//     }
// }

//? out put (Normal Terminations)
// Statement 1 ji
// Statement 4 We can not divied zero
// Statement 5 This is Final Block It always Executed is excpection is or not
// Statement 6 Main Method Is END............

//todo case 3   Exception in try st2 and in catch block type exception is not match

// class day5{
//     public static void main(String[] args) {
//         try{
//             System.out.println("Statement 1 ji");
//             int a=10,b=0,c;
//             c=a/b;
//             System.out.println("Statement 2 Result is a/b "  + c);
//             System.out.println("Statement 3 Ji");
//         }
//         catch(NullPointerException a){
//             System.out.println("Statement 4 We can not divied zero");
//         }
//         finally{
//             System.out.println("Statement 5 This is Final Block It always Executed is excpection is or not");
//         }
//         System.out.println("Statement 6 Main Method Is END............");
//     }
// }

//? out put (Abnormal Terminations)
// Statement 1 ji
// Statement 5 This is Final Block It always Executed is excpection is or not
// Exception in thread "main" java.lang.ArithmeticException: / by zero
//         at day5.main(day5.java:165)

//todo case 4   Exception in try st2 nad exception in catch block

// class day5{
//     public static void main(String[] args) {
//         try{
//             System.out.println("Statement 1 ji");
//             int a=10,b=0,c;
//             c=a/b;
//             System.out.println("Statement 2 Result is a/b "  + c);
//             System.out.println("Statement 3 Ji");
//         }
//         catch(ArithmeticException a){
//             int x=10,y=0,t;
//             t=x/y;
//             System.out.println("Statement 4 We can not divied zero");
//         }
//         finally{
//             System.out.println("Statement 5 This is Final Block It always Executed is excpection is or not");
//         }
//         System.out.println("Statement 6 Main Method Is END............");
//     }
// }

//? output  (Abnormal Terminations)
// Statement 1 ji
// Statement 5 This is Final Block It always Executed is excpection is or not
// Exception in thread "main" java.lang.ArithmeticException: / by zero
//         at day5.main(day5.java:173)




//todo case 5   Exception in try st2 and exception in catch block  and exception in finally block

// class day5{
//     public static void main(String[] args) {
//         try{
//             System.out.println("Statement 1 ji");
//             int a=10,b=0,c;
//             c=a/b;
//             System.out.println("Statement 2 Result is a/b "  + c);
//             System.out.println("Statement 3 Ji");
//         }
//         catch(ArithmeticException a){
//             int x=10,y=0,t;
//             t=x/y;
//             System.out.println("Statement 4 We can not divied zero");
//         }
//         finally{
//             int p=10,q=0,r;
//             r=p/q;
//             System.out.println("Statement 5 This is Final Block It always Executed is excpection is or not");
//         }
//         System.out.println("Statement 6 Main Method Is END............");
//     }
// }

//? out put (abnormal Terminations)
// Statement 1 ji
// Exception in thread "main" java.lang.ArithmeticException: / by zero
//         at day5.main(day5.java:210)




//? Multiple Try and catch Block 


// class day5{
//     public static void main(String[] args) {
//         try{
//             System.out.println("st 1");
//             // int a = 10,b=2,c;
//             int a = 10,b=0,c;
//             c = a/b;
//             System.out.println(c);
//         }
//         catch(ArithmeticException a){
//             System.out.println(a);
//         }
//         try{
//             System.out.println("2nd Try block ");
//             int [] k = {1,2,3,4,5};
//             // System.out.println(k[2]);
//             System.out.println(k[6]);
//         }
//         catch(ArrayIndexOutOfBoundsException l){
//             System.out.println(l);
//         }
//         finally{
//             System.out.println("Final Block");
//         }
//     }
// }


//? Single  Try and Multiple catch Block 

// class day5{
//     public static void main(String[] args) {
//         try{
//             int a=10,b=2,c;
//             // int a=10,b=0,c;
//             c= a/b;
//             System.out.println(c);


//             int []k = {1,2,3};
//             System.out.println(k[1]);
//             // System.out.println(k[4]);


//             String l = null;
//             System.out.println(l.toUpperCase());


//         }
//         catch(ArrayIndexOutOfBoundsException ar){
//             System.out.println(ar);
//         }
//         catch(ArithmeticException a){
//             System.out.println(a);
//         }
//         catch(Exception e){
//             System.out.println("All Type exception Is Handeled ");
//         }
//     }
// }




//? Nested   Try   block

// class day5{
//     public static void main(String[] args) {
//         try{
//             try{
    //                 int []k = {1,2,3};
    //                 // System.out.println(k[1]);
    //              System.out.println(k[4]);
    //             }
    //             catch(ArrayIndexOutOfBoundsException ar){
//                 System.out.println(ar);
//             }

//             // int a=10,b=2,c;
//             int a=10,b=0,c;
//             c= a/b;
//             System.out.println(c);
//          }       
//         catch(ArithmeticException a){
    //             System.out.println(a);
    //     }
    // }
    // }



//? throw keyword *****************************************************************************

// class day5{
    //     // implicity handel by jvm
    //     public static void main(String[] args) {
        //         System.out.println(10/0);
        //     }
        // }
        
        // out put :Exception in thread "main" java.lang.ArithmeticException: / by zero
        //         at day5.main(day5.java:348)
        
        

        
        // class day5{
            //     // explicity handel by jvm
            //     public static void main(String[] args) {
                //         // throw new  ArithmeticException(" / by zero not posiible");
                //         throw new  InvalidageException("you are not aligible for vote");
                //     }
                // }
                
                
                
//? throws keyword **************************************************************************

class day5{
    public static void main(String[] args) throws InterruptedException {
        for(int i = 1; i<10 ; i++){
            System.out.println(i);
            Thread.sleep(1000);
        }        
    }
}