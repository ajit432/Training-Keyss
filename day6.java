// date = 10/3/2025

// What is threading in programming? what is multithreading?(3H)
// What is the lifecycle of a thread?(1H)
// How can create thread?(2h)
// What is synchronization, how it work in threading?(2h)

//? ***********************************************************************************************************
// What is threading in programming? what is multithreading?

//! multithreading by extends thread class 
// class mythred extends Thread{
//     public void run(){
//         for(int i=1; i<=10;i++){
//             System.out.println(i);
//             try{

//                 Thread.sleep(1000);
//             }catch(Exception e){
//                 System.out.println("!st Thread");
//             }
//         }
//     }
// }

// class mythred2 extends Thread{
//     public void run(){
//         for(int j=17; j<=23;j++){
//             System.out.println(j);
//             try{

//                 Thread.sleep(1000);
//             }catch(Exception e){
//                 System.out.println(e);
//             }
//         }
//     }
// }

// public class day6 {
//     public static void main(String[] args) throws InterruptedException {
//         mythred my = new mythred();
//         my.start();
//         my.sleep(1000);
//         System.out.println("hiiiii jiiiiiii Good morning jiiiiiiiiiiiiiiiii");

//         mythred2 my2 = new mythred2();
//         my2.start();
//     }
// }
//? ***********************************************************************************************************
//! multithreading by impliment runnable  
// class myrunable implements Runnable{
//     public void run(){
//                 for(int i=1; i<=10;i++){
//                 System.out.println(i);
//                 try{
//                 Thread.sleep(1000);
//                 }catch(Exception e){
//                 System.out.println("!st Thread");
//             }
//         }
//     }
// }
// class myrunable1 implements Runnable{
//     public void run(){
//                 for(int i=14; i<=20;i++){
//                 System.out.println(i);
//                 try{
//                 Thread.sleep(1000);
//                 }catch(Exception e){
//                 System.out.println("!st Thread");
//             }
//         }
//     }
// }
// public class day6 {
//     public static void main(String[] args) {
//         myrunable m1 = new myrunable();
//         Thread n = new Thread(m1);
//         n.start();
//         myrunable m2 = new myrunable();
//         Thread ln = new Thread(m2);
//         ln.start();

//     }
    
// }



//? ***********************************************************************************************************

//! thread schedular
// class Thread_Schedular extends Thread{
//     public void run(){
//         String n = Thread.currentThread().getName();
//         for (int i = 0; i < 3; i++) {
//             System.out.println(n);
//         }
// }
// }
// public class day6 {
//     public static void main(String[] args) {
//         Thread_Schedular t1 = new Thread_Schedular();
//         Thread_Schedular t2 = new Thread_Schedular();
//         Thread_Schedular t3 = new Thread_Schedular();


//         t1.setName("THread1");
//         t2.setName("THread2");
//         t3.setName("THread3");

//         t1.start();
//         t2.start();
//         t3.start();
//     }
// }
//? ***********************************************************************************************************
//! sleep method
// class Thread_Schedular extends Thread{
//     public void run(){
//         String n = Thread.currentThread().getName();
//         try {
//             for (int i = 0; i < 3; i++) {
//                 System.out.println(n);
//                 Thread.sleep(4000);
//             }
//         } catch (Exception e) {
             
//         }
// }
// }
// public class day6 {
//     public static void main(String[] args) {
//         Thread_Schedular t1 = new Thread_Schedular();
//         Thread_Schedular t2 = new Thread_Schedular();
//         Thread_Schedular t3 = new Thread_Schedular();


//         t1.setName("THread1");
//         t2.setName("THread2");
//         t3.setName("THread3");

//         t1.start();
//         t2.start();
//         t3.start();
//     }
// }
//? ***********************************************************************************************************
//! join method
// class Thread_Schedular extends Thread{
//     public void run(){
//         String n = Thread.currentThread().getName();
//         try {
//             for (int i = 0; i < 3; i++) {
//                 System.out.println(n);
//                 Thread.sleep(4000);
//             }
//         } catch (Exception e) {
             
//         }
// }
// }
// public class day6 {
//     public static void main(String[] args) {
//         Thread_Schedular t1 = new Thread_Schedular();
//         Thread_Schedular t2 = new Thread_Schedular();
//         Thread_Schedular t3 = new Thread_Schedular();


//         t1.setName("THread1");
//         t2.setName("THread2");
//         t3.setName("THread3");

//         t2.start();
//         try {
//             t2.join();
//         } catch (Exception e) {
//             // TODO: handle exception
//         }
//         t1.start();
//         t3.start();
//     }
// }
//? ***********************************************************************************************************
//! suspend and resume 
// class A extends Thread{
//     public void run (){
//        for (int i = 0; i < 3; i++) {
//         String n = Thread.currentThread().getName();
//         System.out.println(n);
//        }
//     }
// }

// public class day6 {

//     public static void main(String[] args) {
//         A t1 = new A() ;
//         A t2 = new A() ;
//         A t3 = new A() ;


//         t1.setName("Thread 1");
//         t2.setName("Thread 2");
//         t3.setName("Thread 3");

//         t1.start();
//         t2.start();
//         t2.suspend();
//         t3.start();
//         t2.resume();
//     }
// }

//? ***********************************************************************************************************

//! Yield()

// class A extends Thread{
//     public void run(){
//         String n  = Thread.currentThread().getName();
//         for (int i = 0; i < 3; i++) {
//             System.out.println(n);
//             Thread.yield();
//             System.out.println(("******************"));
//         }
//     }
// }
// class B extends Thread{
//     public void run(){
//         String m  = Thread.currentThread().getName();
//         for (int i = 0; i < 3; i++) {
//             System.out.println(m);
//         }
//     }
// }

// public class day6 {

//     public static void main(String[] args) {
//         A t1= new A();
//         B t2= new B();

//         t1.setName("AJIT");
//         t2.setName("MITHU");

//         t1.start();
//         t2.start();
//     }
// }

//? ***********************************************************************************************************
//! Stop()

// class A extends Thread{
//     public void run(){
//         String n  = Thread.currentThread().getName();
//         for (int i = 0; i < 3; i++) {
//                 System.out.println(n);
//                 Thread.yield();
//                 System.out.println(("******************"));
//             }
//         }
//     }   
//     public class day6 {
        
//         public static void main(String[] args) {
//             A t1= new A();
//             A t2 = new A();
//             A t3 = new A();
            
            
//             t1.setName("AJIT");
//             t2.setName("Mithu");
//             t3.setName("Deep");
            
            
//             t1.start();
//             t2.start();
//             t2.stop();
//             t3.start();
            
//         }
//     }
    
//? ***********************************************************************************************************

//! isAlive method 

// class A extends Thread{
//         public void run(){
    //             System.out.println("IsALive Methode ::::::::::::");            
    //             }
    //         }   
    //         public class day6 {
        
    //             public static void main(String[] args) {
        //                 A t1= new A();
        //                 A t2 = new A();
        //                 t1.setName("AJIT");
        //                 t2.setName("Mithu");
        
        //                 System.out.println(t1.isAlive());
        //                 t1.start();
        //                 System.out.println(t1.isAlive());
        //                 t2.start();
        
        //             }
        //         }
//? ***********************************************************************************************************

//! intrrupt method 

// class A extends Thread{
//     public void run (){
//         try {
//             for (int i = 0; i < 3; i++) {
//             System.out.println("HIIIIIIIIIIIIIIIII ");
//             Thread.sleep(1000);
//             }
//         } catch (Exception e) {
//             // TODO: handle exception
//         }
//     }
// }


// public class day6 {

//     public static void main(String[] args) {
//         A t1 = new A();

//         t1.start();
//         // t1.interrupt();
//     }
// }
//? ***********************************************************************************************************
//! SetPriority and get priority

class A extends Thread{
    public void run(){
        System.out.println(Thread.currentThread().getName());
        System.out.println(Thread.currentThread().getPriority());
    }
}
public class day6 {

    public static void main(String[] args) {
        A t1 =new A();
        A t2  =new A();
        A t3  =new A();


        t1.setName("AJIT 1");
        t2.setName("MITHU 2");
        t3.setName("DEEP 3");


        t1.setPriority(3);
        t2.setPriority(10);
        t3.setPriority(2);


        t1.start();
        t2.start();
        t3.start();

    }
}