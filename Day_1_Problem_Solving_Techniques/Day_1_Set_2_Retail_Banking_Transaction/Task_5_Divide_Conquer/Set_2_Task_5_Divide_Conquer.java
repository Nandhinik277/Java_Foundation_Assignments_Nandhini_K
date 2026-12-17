
package Day_1_Problem_Solving_Techniques.Day_1_Set_2_Retail_Banking_Transaction.Task_5_Divide_Conquer;

class TransactionAmount {
    String transactionId;
    long amountPaise;

    TransactionAmount(String transactionId, long amountPaise) {
        this.transactionId = transactionId;
        this.amountPaise = amountPaise;
    }
}

class MinMaxResult {
    long minimum;
    long maximum;
    int comparisons;

    MinMaxResult(long minimum, long maximum, int comparisons) {
        this.minimum = minimum;
        this.maximum = maximum;
        this.comparisons = comparisons;
    }
}

public class Set_2_Task_5_Divide_Conquer {

    static MinMaxResult bruteForce(TransactionAmount[] transactions) {
        long minimum = transactions[0].amountPaise;
        long maximum = transactions[0].amountPaise;
        int comparisons = 0;

        for (int i = 1; i < transactions.length; i++) {
            comparisons++;
            if (transactions[i].amountPaise < minimum) {
                minimum = transactions[i].amountPaise;
            }

            comparisons++;
            if (transactions[i].amountPaise > maximum) {
                maximum = transactions[i].amountPaise;
            }
        }

        return new MinMaxResult(minimum, maximum, comparisons);
    }

    static MinMaxResult divideAndConquer(
            TransactionAmount[] transactions, int low, int high) {

        if (low == high) {
            return new MinMaxResult(
                    transactions[low].amountPaise,
                    transactions[low].amountPaise,
                    0
            );
        }

        if (high == low + 1) {
            long first = transactions[low].amountPaise;
            long second = transactions[high].amountPaise;

            if (first < second) {
                return new MinMaxResult(first, second, 1);
            } else {
                return new MinMaxResult(second, first, 1);
            }
        }

        int mid = low + (high - low) / 2;

        MinMaxResult left =
                divideAndConquer(transactions, low, mid);

        MinMaxResult right =
                divideAndConquer(transactions, mid + 1, high);

        long minimum;
        long maximum;
        int comparisons = left.comparisons + right.comparisons;

        comparisons++;
        minimum = Math.min(left.minimum, right.minimum);

        comparisons++;
        maximum = Math.max(left.maximum, right.maximum);

        return new MinMaxResult(minimum, maximum, comparisons);
    }

    static void displayResult(String method, MinMaxResult result) {
        System.out.println("\n" + method);
        System.out.printf("Minimum Transaction Amount: Rs. %.2f%n",
                result.minimum / 100.0);
        System.out.printf("Maximum Transaction Amount: Rs. %.2f%n",
                result.maximum / 100.0);
        System.out.println("Comparisons: " + result.comparisons);
    }

    public static void main(String[] args) {

        TransactionAmount[] transactions = {
            new TransactionAmount("TXN8001", 250000),
            new TransactionAmount("TXN8002", 125000),
            new TransactionAmount("TXN8003", 450000),
            new TransactionAmount("TXN8004",  75000),
            new TransactionAmount("TXN8005", 320000),
            new TransactionAmount("TXN8006", 510000),
            new TransactionAmount("TXN8007",  95000),
            new TransactionAmount("TXN8008", 275000)
        };

        System.out.println("==============================================");
        System.out.println(" RETAIL BANKING TRANSACTION REVIEW");
        System.out.println(" TASK 5 - DIVIDE AND CONQUER");
        System.out.println("==============================================");

        System.out.println("\n--- DAILY TRANSACTION AMOUNTS ---");

        for (TransactionAmount transaction : transactions) {
            System.out.printf("%s : Rs. %.2f%n",
                    transaction.transactionId,
                    transaction.amountPaise / 100.0);
        }

        MinMaxResult bruteResult = bruteForce(transactions);

        MinMaxResult divideResult =
                divideAndConquer(transactions, 0, transactions.length - 1);

        System.out.println("\n--- MINIMUM AND MAXIMUM ANALYSIS ---");

        displayResult("BRUTE-FORCE APPROACH", bruteResult);
        displayResult("DIVIDE AND CONQUER APPROACH", divideResult);

        System.out.println("\n--- COMPARISON ---");
        System.out.println("Both approaches produce the same minimum and maximum.");

        System.out.println("\n==============================================");
        System.out.println(" TASK 5 EXECUTION COMPLETED");
        System.out.println("==============================================");
    }
}
