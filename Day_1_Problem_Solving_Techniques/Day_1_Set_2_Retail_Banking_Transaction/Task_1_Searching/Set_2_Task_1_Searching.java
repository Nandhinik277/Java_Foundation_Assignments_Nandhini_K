
package Day_1_Problem_Solving_Techniques.Day_1_Set_2_Retail_Banking_Transaction.Task_1_Searching;

public class Set_2_Task_1_Searching {

    private static final int SIZE = 100_000;
    private static final int START_ID = 100_001;

    
    public static int binarySearch(int[] ids, int target) {

        int low = 0;
        int high = ids.length - 1;
        int comparisons = 0;

        while (low <= high) {

            int mid = low + (high - low) / 2;
            comparisons++;

            if (ids[mid] == target) {
                return comparisons;
            }

            if (ids[mid] < target) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return comparisons;
    }

    public static int linearSearch(int[] ids, int target) {

        int comparisons = 0;

        for (int id : ids) {

            comparisons++;

            if (id == target) {
                return comparisons;
            }
        }

        return comparisons;
    }

    public static void main(String[] args) {

        int[] transactionIds = new int[SIZE];

        for (int i = 0; i < SIZE; i++) {
            transactionIds[i] = START_ID + i;
        }

        System.out.println("========================================");
        System.out.println(" RETAIL BANKING TRANSACTION REVIEW");
        System.out.println(" TASK 1 - SEARCHING");
        System.out.println("========================================");

        System.out.println("Total Transaction IDs: " + SIZE);
        System.out.println("First Transaction ID : " + transactionIds[0]);
        System.out.println("Last Transaction ID  : " +
                transactionIds[SIZE - 1]);

        int bestTarget = transactionIds[(SIZE - 1) / 2];

        int bestBinary = binarySearch(transactionIds, bestTarget);
        int bestLinear = linearSearch(transactionIds, bestTarget);

        int worstBinary = 0;
        int worstBinaryTarget = -1;

        long totalBinaryComparisons = 0;

        for (int target : transactionIds) {

            int comparisons = binarySearch(transactionIds, target);

            totalBinaryComparisons += comparisons;

            if (comparisons > worstBinary) {
                worstBinary = comparisons;
                worstBinaryTarget = target;
            }
        }

        double averageBinary =
                (double) totalBinaryComparisons / SIZE;

        int worstLinear = SIZE;
        double averageLinear = (SIZE + 1) / 2.0;

        System.out.println("\n--- BEST CASE ---");
        System.out.println("Target ID: " + bestTarget);
        System.out.println("Binary Search Comparisons: " + bestBinary);
        System.out.println("Linear Search Comparisons: " + bestLinear);

        System.out.println("\n--- AVERAGE CASE ---");
        System.out.printf("Binary Search Average Comparisons: %.3f%n",
                averageBinary);
        System.out.printf("Linear Search Average Comparisons: %.3f%n",
                averageLinear);

        System.out.println("\n--- WORST CASE ---");
        System.out.println("Binary Search Target ID: " +
                worstBinaryTarget);
        System.out.println("Binary Search Comparisons: " +
                worstBinary);
        System.out.println("Linear Search Comparisons: " +
                worstLinear);

        int missingTarget = 999_999;

        System.out.println("\n--- UNSUCCESSFUL SEARCH ---");
        System.out.println("Target ID: " + missingTarget);
        System.out.println("Binary Search Comparisons: " +
                binarySearch(transactionIds, missingTarget));
        System.out.println("Linear Search Comparisons: " +
                linearSearch(transactionIds, missingTarget));

        System.out.println("\n========================================");
        System.out.println(" SEARCH PERFORMANCE SUMMARY");
        System.out.println("========================================");

        System.out.println("Binary Search is more efficient for");
        System.out.println("large sorted transaction datasets.");

        System.out.println("========================================");
    }
}
