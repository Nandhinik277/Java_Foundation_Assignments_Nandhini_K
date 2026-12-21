
import java.util.Scanner;

public class Set_2_Task_4_Sliding_Window {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.println("================================================");
        System.out.println(" INSURANCE CLAIM DAILY ANALYSIS");
        System.out.println("================================================");

        System.out.print("Enter number of days: ");
        int n = sc.nextInt();

        if (n < 0) {
            System.out.println("Invalid number of days.");
            sc.close();
            return;
        }

        int[] claims = new int[n];

        System.out.println("\nEnter daily claim counts:");

        for (int i = 0; i < n; i++) {
            System.out.print("Day " + (i + 1) + ": ");
            claims[i] = sc.nextInt();
        }

        int left = 0;
        int bestStart = -1;
        int bestLength = 0;

        for (int right = 0; right < n; right++) {

            if (claims[right] <= 100) {
                left = right + 1;
            } else {
                int currentLength = right - left + 1;

                if (currentLength > bestLength) {
                    bestLength = currentLength;
                    bestStart = left;
                }
            }
        }

        System.out.println("\nCLAIM ANALYSIS");
        System.out.println("--------------------------------");

        if (bestLength == 0) {
            System.out.println("No consecutive days exceeded 100 claims.");
        } else {
            System.out.println("Longest consecutive run: " + bestLength + " days");
            System.out.println("Starting day: " + (bestStart + 1));
            System.out.println("Ending day: " + (bestStart + bestLength));

            System.out.println("Daily claims in this run:");

            for (int i = bestStart; i < bestStart + bestLength; i++) {
                System.out.println("Day " + (i + 1) + ": " + claims[i]);
            }
        }

        System.out.println("\n================================================");
        System.out.println(" CLAIM ANALYSIS COMPLETED");
        System.out.println("================================================");

        sc.close();
    }
}
