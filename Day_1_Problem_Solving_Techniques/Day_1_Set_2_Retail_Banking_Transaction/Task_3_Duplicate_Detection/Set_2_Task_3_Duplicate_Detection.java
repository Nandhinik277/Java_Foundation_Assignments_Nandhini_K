
package Day_1_Problem_Solving_Techniques.Day_1_Set_2_Retail_Banking_Transaction.Task_3_Duplicate_Detection;

import java.time.Duration;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class Set_2_Task_3_Duplicate_Detection {

    private static final long DUPLICATE_WINDOW_SECONDS = 60;

    static class Transaction {

        int transactionId;
        String accountNumber;
        long amountInPaise;
        String merchant;
        LocalDateTime postingTime;

        Transaction(int transactionId, String accountNumber,
                    long amountInPaise, String merchant,
                    String postingTime) {

            this.transactionId = transactionId;
            this.accountNumber = accountNumber;
            this.amountInPaise = amountInPaise;
            this.merchant = merchant;
            this.postingTime = LocalDateTime.parse(
                    postingTime.replace(" ", "T"));
        }

        @Override
        public String toString() {

            return String.format(
                    "TXN%-5d | Account: %-8s | Amount: Rs. %.2f | Merchant: %-10s | Time: %s",
                    transactionId,
                    accountNumber,
                    amountInPaise / 100.0,
                    merchant,
                    postingTime
            );
        }
    }

    static class TransactionKey {

        String accountNumber;
        long amountInPaise;
        String merchant;

        TransactionKey(Transaction transaction) {

            this.accountNumber = transaction.accountNumber;
            this.amountInPaise = transaction.amountInPaise;
            this.merchant = transaction.merchant;
        }

        @Override
        public boolean equals(Object obj) {

            if (this == obj) {
                return true;
            }

            if (!(obj instanceof TransactionKey)) {
                return false;
            }

            TransactionKey other = (TransactionKey) obj;

            return accountNumber.equals(other.accountNumber)
                    && amountInPaise == other.amountInPaise
                    && merchant.equals(other.merchant);
        }

        @Override
        public int hashCode() {

            return java.util.Objects.hash(
                    accountNumber,
                    amountInPaise,
                    merchant
            );
        }
    }

    static class DuplicateRecord {

        Transaction original;
        Transaction duplicate;
        long timeDifference;

        DuplicateRecord(Transaction original,
                        Transaction duplicate,
                        long timeDifference) {

            this.original = original;
            this.duplicate = duplicate;
            this.timeDifference = timeDifference;
        }
    }

    public static List<DuplicateRecord> findDuplicates(
            Transaction[] transactions) {

        Map<TransactionKey, List<Transaction>> transactionMap =
                new HashMap<>();

        List<DuplicateRecord> duplicates = new ArrayList<>();

        for (Transaction current : transactions) {

            TransactionKey key = new TransactionKey(current);

            List<Transaction> previousTransactions =
                    transactionMap.get(key);

            if (previousTransactions == null) {

                previousTransactions = new ArrayList<>();
                transactionMap.put(key, previousTransactions);
            }

            for (Transaction previous : previousTransactions) {

                long difference = Math.abs(
                        Duration.between(
                                previous.postingTime,
                                current.postingTime
                        ).getSeconds()
                );

                if (difference <= DUPLICATE_WINDOW_SECONDS) {

                    duplicates.add(
                            new DuplicateRecord(
                                    previous,
                                    current,
                                    difference
                            )
                    );

                    break;
                }
            }

            previousTransactions.add(current);
        }

        return duplicates;
    }

    public static void main(String[] args) {

        Transaction[] transactions = {

            new Transaction(5001, "ACC001", 250000,
                    "Amazon", "2026-12-17 10:00:00"),

            new Transaction(5002, "ACC001", 250000,
                    "Amazon", "2026-12-17 10:00:45"),

            new Transaction(5003, "ACC001", 250000,
                    "Amazon", "2026-12-17 10:02:00"),

            new Transaction(5004, "ACC002", 250000,
                    "Amazon", "2026-12-17 10:00:30"),

            new Transaction(5005, "ACC001", 250000,
                    "Flipkart", "2026-12-17 10:00:30"),

            new Transaction(5006, "ACC001", 250000,
                    "Amazon", "2026-12-17 10:02:40")
        };

        System.out.println("==============================================");
        System.out.println(" RETAIL BANKING TRANSACTION REVIEW");
        System.out.println(" TASK 3 - DUPLICATE DETECTION");
        System.out.println("==============================================");

        System.out.println("\n--- TRANSACTION RECORDS ---");

        for (Transaction transaction : transactions) {
            System.out.println(transaction);
        }

        List<DuplicateRecord> duplicates =
                findDuplicates(transactions);

        System.out.println("\n--- DUPLICATE POSTINGS ---");

        if (duplicates.isEmpty()) {

            System.out.println("No duplicate postings found.");

        } else {

            for (DuplicateRecord record : duplicates) {

                System.out.println("\nOriginal Transaction:");
                System.out.println(record.original);

                System.out.println("Duplicate Transaction:");
                System.out.println(record.duplicate);

                System.out.println(
                        "Time Difference: "
                        + record.timeDifference + " seconds"
                );

                System.out.println(
                        "Status: POTENTIAL DUPLICATE"
                );
            }
        }

        System.out.println("\n==============================================");
        System.out.println(" DUPLICATE DETECTION SUMMARY");
        System.out.println("==============================================");

        System.out.println(
                "Total Transactions: " + transactions.length
        );

        System.out.println(
                "Duplicate Postings Detected: " + duplicates.size()
        );

        System.out.println(
                "Duplicate Time Window: 60 seconds"
        );

        System.out.println(
                "Matching Conditions: Account, Amount and Merchant"
        );

        System.out.println("==============================================");
    }
}
