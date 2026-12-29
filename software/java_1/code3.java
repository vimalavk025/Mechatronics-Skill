import java.util.Scanner;
public class code3 {
    public static void main(String[] args){
        Scanner sc= new Scanner(System.in);
       int a=sc.nextInt();

       if(a>40)
       {
        System.out.print("Pass");
       }
       else
        {
            System.out.print("fail");
        }
        sc.close();
    }
    
}
