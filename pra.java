
// output statemennt

// public class pra {
//     public static void main(String[] args){
//         System.out.println("*");
//         System.out.println("**");
//         System.out.println("***");
//         System.out.println("****");
//     }
// }


// variable and data type and input statements
import java.util.*;

class pra{
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in );
        System.out.println("Enter Your !st No.");
        
        int num1 = sc.nextInt();
        // Scanner sc1 = new Scanner(System.in );
        System.out.println("Enter Your 2ndst No.");
        int num2 = sc.nextInt();

        int sum = num1 + num2 ;
        System.out.println(sum);


    }
}