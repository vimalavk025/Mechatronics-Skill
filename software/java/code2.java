import java.util.Scanner;
public class code2 {
    public static void main(String[] args){
         Scanner sc= new Scanner(System.in);
         int a=sc.nextInt();
         int b=sc.nextInt();

         if(a>b)
         {
              System.out.print("graterr number is"+a);
         }
         else if(b>a)
         {
            System.out.print("grater number is b"+b);
         }
         sc.close();
    }
    
    
}
