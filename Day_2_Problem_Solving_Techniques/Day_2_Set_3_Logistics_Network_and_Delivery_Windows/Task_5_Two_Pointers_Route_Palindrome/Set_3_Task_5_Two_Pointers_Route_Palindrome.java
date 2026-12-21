
import java.util.Scanner;

public class Set_3_Task_5_Two_Pointers_Route_Palindrome {

    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);

        System.out.println("================================================");
        System.out.println(" LOGISTICS ROUTE PALINDROME CHECKER");
        System.out.println("================================================");

        System.out.println("\nROUTE PALINDROME ANALYSIS");
        System.out.println("--------------------------------");

        System.out.println("Example: H01 -> H02 -> H03 -> H02 -> H01");

        System.out.print("\nEnter Delivery Route: ");
        String route = scanner.nextLine().trim();

        if (route.isEmpty()) {
            System.out.println("Empty route is not valid.");
            scanner.close();
            return;
        }

        String[] hubs = route.split("[^a-zA-Z0-9]+");

        int left = 0;
        int right = hubs.length - 1;

        boolean isPalindrome = true;

        System.out.println("\nNORMALIZED HUB ROUTE");
        System.out.println("--------------------------------");

        for (String hub : hubs) {
            System.out.print(hub.toUpperCase() + " ");
        }

        System.out.println("\n\nTWO POINTER COMPARISON");
        System.out.println("--------------------------------");

        while (left < right) {

            System.out.println(
                hubs[left].toUpperCase() + " vs "
                + hubs[right].toUpperCase()
            );

            if (!hubs[left].equalsIgnoreCase(hubs[right])) {
                isPalindrome = false;
                break;
            }

            left++;
            right--;
        }

        System.out.println("\nPALINDROME RESULT");
        System.out.println("--------------------------------");

        if (isPalindrome) {
            System.out.println("The delivery route is a PALINDROME.");
        } else {
            System.out.println("The delivery route is NOT a PALINDROME.");
        }

        System.out.println("\nTotal Hub Codes: " + hubs.length);

        System.out.println("\n================================================");
        System.out.println(" ROUTE PALINDROME ANALYSIS COMPLETED");
        System.out.println("================================================");

        scanner.close();
    }
}
