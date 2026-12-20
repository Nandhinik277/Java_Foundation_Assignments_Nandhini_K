
import java.util.Scanner;

public class Set_1_Task_5_Two_Pointers {

    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);

        int[] orderValues = {
            100, 200, 300, 400, 500, 600, 700
        };

        System.out.println("================================================");
        System.out.println(" E-COMMERCE GIFT CARD PAIR MATCHING SYSTEM");
        System.out.println("================================================");

        System.out.println("\nSORTED ORDER VALUES");
        System.out.println("--------------------------------");

        for (int value : orderValues) {
            System.out.print(value + " ");
        }

        System.out.print("\n\nEnter Gift Card Value: ");
        int target = scanner.nextInt();

        int left = 0;
        int right = orderValues.length - 1;

        int pairCount = 0;

        System.out.println("\nMATCHING ORDER PAIRS");
        System.out.println("--------------------------------");

        while (left < right) {

            int sum = orderValues[left] + orderValues[right];

            if (sum == target) {

                pairCount++;

                System.out.println(
                    "Pair " + pairCount + ": "
                    + orderValues[left] + " + "
                    + orderValues[right] + " = " + target
                );

                left++;
                right--;

            } else if (sum < target) {

                left++;

            } else {

                right--;
            }
        }

        System.out.println("\nGIFT CARD MATCHING SUMMARY");
        System.out.println("--------------------------------");

        System.out.println("Gift Card Value: " + target);
        System.out.println("Total Matching Pairs: " + pairCount);

        if (pairCount > 0) {
            System.out.println(
                "Matching order pairs found successfully."
            );
        } else {
            System.out.println(
                "No matching order pairs found."
            );
        }

        System.out.println("\n================================================");
        System.out.println(" GIFT CARD ANALYSIS COMPLETED");
        System.out.println("================================================");

        scanner.close();
    }
}
