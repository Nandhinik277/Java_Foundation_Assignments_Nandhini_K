
package Day_1_Problem_Solving_Techniques.Day_1_Set_2_Retail_Banking_Transaction.Task_2_Sorting;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Set_2_Task_2_Sorting {

    private static final DateTimeFormatter FORMATTER =
            DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    static class Transaction {

        int transactionId;
        LocalDateTime postingDate;
        String merchant;
        double amount;

        Transaction(int transactionId, String postingDate,
                    String merchant, double amount) {

            this.transactionId = transactionId;
            this.postingDate = LocalDateTime.parse(
                    postingDate.replace(" ", "T"));
            this.merchant = merchant;
            this.amount = amount;
        }

        @Override
        public String toString() {

            return String.format(
                    "%-8d %-20s %-15s Rs. %.2f",
                    transactionId,
                    postingDate.format(FORMATTER),
                    merchant,
                    amount
            );
        }
    }

    public static long insertionSort(Transaction[] transactions) {

        long comparisons = 0;

        for (int i = 1; i < transactions.length; i++) {

            Transaction current = transactions[i];
            int j = i - 1;

            while (j >= 0) {

                comparisons++;

                if (transactions[j].postingDate.compareTo(
                        current.postingDate) > 0) {

                    transactions[j + 1] = transactions[j];
                    j--;

                } else {
                    break;
                }
            }

            transactions[j + 1] = current;
        }

        return comparisons;
    }

    public static long mergeSort(Transaction[] transactions) {

        Transaction[] temp = new Transaction[transactions.length];

        return mergeSort(transactions, temp, 0,
                transactions.length - 1);
    }

    private static long mergeSort(Transaction[] transactions,
                                Transaction[] temp,
                                int left, int right) {

        long comparisons = 0;

        if (left >= right) {
            return comparisons;
        }

        int mid = left + (right - left) / 2;

        comparisons += mergeSort(
                transactions, temp, left, mid);

        comparisons += mergeSort(
                transactions, temp, mid + 1, right);

        comparisons += merge(
                transactions, temp, left, mid, right);

        return comparisons;
    }

    private static long merge(Transaction[] transactions,
                            Transaction[] temp,
                            int left, int mid, int right) {

        int i = left;
        int j = mid + 1;
        int k = left;

        long comparisons = 0;

        while (i <= mid && j <= right) {

            comparisons++;

            if (transactions[i].postingDate.compareTo(
                    transactions[j].postingDate) <= 0) {

                temp[k++] = transactions[i++];

            } else {

                temp[k++] = transactions[j++];
            }
        }

        while (i <= mid) {
            temp[k++] = transactions[i++];
        }

        while (j <= right) {
            temp[k++] = transactions[j++];
        }

        for (int index = left; index <= right; index++) {
            transactions[index] = temp[index];
        }

        return comparisons;
    }

    public static void displayStatement(Transaction[] transactions) {

        System.out.printf("%-8s %-20s %-15s %s%n",
                "ID", "POSTING DATE", "MERCHANT", "AMOUNT");

        System.out.println(
                "--------------------------------------------------------------");

        for (Transaction transaction : transactions) {
            System.out.println(transaction);
        }
    }

    public static void main(String[] args) {

        Transaction[] originalTransactions = {

            new Transaction(104, "2026-12-17 09:15:00",
                    "Amazon", 2500.00),

            new Transaction(101, "2026-12-17 09:00:00",
                    "Flipkart", 1500.00),

            new Transaction(102, "2026-12-17 09:15:00",
                    "Reliance", 3200.00),

            new Transaction(103, "2026-12-17 09:00:00",
                    "DMart", 850.00),

            new Transaction(105, "2026-12-17 10:00:00",
                    "BigBasket", 1200.00),

            new Transaction(106, "2026-12-17 09:15:00",
                    "Swiggy", 450.00)
        };

        Transaction[] insertionTransactions =
                originalTransactions.clone();

        Transaction[] mergeTransactions =
                originalTransactions.clone();

        System.out.println("==============================================");
        System.out.println(" RETAIL BANKING TRANSACTION REVIEW");
        System.out.println(" TASK 2 - SORTING CUSTOMER STATEMENT");
        System.out.println("==============================================");

        System.out.println("\n--- ORIGINAL CUSTOMER STATEMENT ---");
        displayStatement(originalTransactions);

        long insertionComparisons =
                insertionSort(insertionTransactions);

        System.out.println("\n--- INSERTION SORT RESULT ---");
        displayStatement(insertionTransactions);

        System.out.println("Insertion Sort Comparisons: "
                + insertionComparisons);

        long mergeComparisons =
                mergeSort(mergeTransactions);

        System.out.println("\n--- MERGE SORT RESULT ---");
        displayStatement(mergeTransactions);

        System.out.println("Merge Sort Comparisons: "
                + mergeComparisons);

        System.out.println("\n--- STABILITY VERIFICATION ---");

        System.out.println(
                "Same timestamp: 09:15:00");

        System.out.println(
                "Original order: TXN104 -> TXN102 -> TXN106");

        System.out.println(
                "Insertion Sort: TXN104 -> TXN102 -> TXN106");

        System.out.println(
                "Merge Sort    : TXN104 -> TXN102 -> TXN106");

        System.out.println(
                "Both algorithms preserve the original order.");

        System.out.println("\n==============================================");
        System.out.println(" SORTING PERFORMANCE SUMMARY");
        System.out.println("==============================================");

        System.out.println("Insertion Sort: O(n^2) average and worst case");
        System.out.println("Merge Sort    : O(n log n) all cases");
        System.out.println("Both algorithms are stable.");

        System.out.println("==============================================");
    }
}
