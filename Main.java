//! day 4 (6/03/2025)
// ***************************************************************************************************************
    //! Task=10:3h: Read in details about Method Overridding and Method Overloading
    //! Task=11:2h: What the use of "super" and "static" keyword? create sample code to user super and static keywords.
    //! Task=12:3h: Read in details about to use date class and dateformating
// ***************************************************************************************************************



// Task=12:: Read in details about to use date class and dateformating
//? In Java, the Date class and date formatting are widely used for handling date and time operations. Java provides a set of classes in the java.util and java.text packages to work with dates, times, and their formatting.



// Local DAte
// import java.time.LocalDate;
// import java.time.Month;
// class Main{
//     public static void main(String [] arg){
//         // tody date
//         LocalDate today = LocalDate.now();
//         System.out.println("The Date of today :" + today);


//         // some method on today 
//         int dayofmonth = today.getDayOfMonth();
//         System.out.println("The Day no. is  :" + dayofmonth); // print the today month

//         Month month = today.getMonth();
//         int month1 = today.getMonthValue();
//         int year = today.getYear();
//         System.out.println("The Month of today Date is  :" + month); // print the today month in char
//         System.out.println("The Month of today Date is  :" + month1); // print the today month in number
//         System.out.println("The year of today Date is  :" + year); // print the today year

//         LocalDate yesterday = today.minusDays(1);
//         System.out.println("The  Yesterday Date is  :" + yesterday);

        


//         // My date given my mw 
//         // LocalDate mydate = LocalDate.of(2003,02,11);
//         // System.out.println(mydate);


//             // isAfter Method 
//         if (today.isAfter(yesterday)){
//             System.out.println("Han Ji ");
//         }
//     }
// }
 




// ?Local Time 
//? ===================

// import java.time.LocalTime;
// class Main{
//     public static void main(String[] arg ){

//         // Curent time of the computr 
//         LocalTime nowtime = LocalTime.now();
//         System.out.println(nowtime);

//         // given by the user time 
//         LocalTime CustomeTime = LocalTime.of(12,30,30);
//         System.out.println(CustomeTime);
//     }
// }



// ?Local DateTime
//? ===================


// import java.time.LocalDateTime;
// class Main{
//     public static void main(String[] args) {
//         LocalDateTime now = LocalDateTime.now();// curent time and date
//         System.out.println(now);//
        
//         LocalDateTime custome = LocalDateTime.of(2003, 3, 11, 12, 45, 30);
//         System.out.println(custome);//



//     }
// }

// ?Zone DateTime
//? ===================
// import java.time.ZonedDateTime;
// import java.time.ZoneId;

// class Main{
//     public static void main(String[] args) {
//         ZonedDateTime naow = ZonedDateTime.now();
//         System.out.println(naow);
//     }




