
import java.util.Scanner;
import java.util.Arrays;

public class Set_2_Task_5_Two_Pointers {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.println("================================================");
        System.out.println(" INSURANCE CLAIM MERGING SYSTEM");
        System.out.println("================================================");

        System.out.print("\nEnter number of claims in Regional Office A: ");
        int n = sc.nextInt();

        if (n < 0) {
            System.out.println("Invalid number of claims.");
            sc.close();
            return;
        }

        int[] officeA = new int[n];

        System.out.println("\nEnter sorted claim IDs for Office A:");

        for (int i = 0; i < n; i++) {
            System.out.print("Claim ID " + (i + 1) + ": ");
            officeA[i] = sc.nextInt();

            if (i > 0 && officeA[i] < officeA[i - 1]) {
                System.out.println("Input must be sorted in ascending order.");
                sc.close();
                return;
            }
        }

        System.out.print("\nEnter number of claims in Regional Office B: ");
        int m = sc.nextInt();

        if (m < 0) {
            System.out.println("Invalid number of claims.");
            sc.close();
            return;
        }

        int[] officeB = new int[m];

        System.out.println("\nEnter sorted claim IDs for Office B:");

        for (int i = 0; i < m; i++) {
            System.out.print("Claim ID " + (i + 1) + ": ");
            officeB[i] = sc.nextInt();

            if (i > 0 && officeB[i] < officeB[i - 1]) {
                System.out.println("Input must be sorted in ascending order.");
                sc.close();
                return;
            }
        }

        int[] merged = new int[n + m];

        int i = 0;
        int j = 0;
        int k = 0;

        while (i < n && j < m) {

            if (officeA[i] <= officeB[j]) {
                merged[k++] = officeA[i++];
            } else {
                merged[k++] = officeB[j++];
            }
        }

        while (i < n) {
            merged[k++] = officeA[i++];
        }

        while (j < m) {
            merged[k++] = officeB[j++];
        }

        System.out.println("\nREGIONAL OFFICE A CLAIMS");
        System.out.println("--------------------------------");
        System.out.println(Arrays.toString(officeA));

        System.out.println("\nREGIONAL OFFICE B CLAIMS");
        System.out.println("--------------------------------");
        System.out.println(Arrays.toString(officeB));

        System.out.println("\nMERGED SORTED CLAIM LIST");
        System.out.println("--------------------------------");
        System.out.println(Arrays.toString(merged));

        System.out.println("\nMERGING SUMMARY");
        System.out.println("--------------------------------");
        System.out.println("Office A Claims: " + n);
        System.out.println("Office B Claims: " + m);
        System.out.println("Total Merged Claims: " + merged.length);

        System.out.println("\n================================================");
        System.out.println(" CLAIM MERGING COMPLETED SUCCESSFULLY");
        System.out.println("================================================");

        sc.close();
    }
}
