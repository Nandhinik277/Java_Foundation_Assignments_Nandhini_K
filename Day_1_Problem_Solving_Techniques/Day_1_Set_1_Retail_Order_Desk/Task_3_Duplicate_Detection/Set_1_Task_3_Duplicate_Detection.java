
package Day_1_Problem_Solving_Techniques.Day_1_Set_1_Retail_Order_Desk.Task_3_Duplicate_Detection;

import java.io.File;
import java.io.FileNotFoundException;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.HashMap;
import java.util.Map;
import java.util.Scanner;

public class Set_1_Task_3_Duplicate_Detection {

    static class Order {
        int orderId;
        String customerId;
        BigDecimal amount;
        LocalDateTime createdAt;

        Order(int orderId, String customerId, BigDecimal amount,
            LocalDateTime createdAt) {
            this.orderId = orderId;
            this.customerId = customerId;
            this.amount = amount;
            this.createdAt = createdAt;
        }
    }

    public static void main(String[] args) throws FileNotFoundException {

        Map<String, Order> orderMap = new HashMap<>();
        int totalOrders = 0;
        int duplicateCount = 0;

        File file = new File("Day_1_Set_1_Retail_Order_Desk/orders.csv");
        Scanner scanner = new Scanner(file);

        System.out.println("--- DUPLICATE ORDER DETECTION ---");

        while (scanner.hasNextLine()) {

            String line = scanner.nextLine().trim();

            if (line.isEmpty() || line.toLowerCase().startsWith("orderid,")) {
                continue;
            }

            String[] data = line.split(",", -1);

            if (data.length != 4) {
                System.out.println("Skipping invalid row: " + line);
                continue;
            }

            int orderId = Integer.parseInt(data[0].trim());
            String customerId = data[1].trim();
            BigDecimal amount = new BigDecimal(data[2].trim());
            LocalDateTime createdAt = LocalDateTime.parse(data[3].trim());

            Order order = new Order(orderId, customerId, amount, createdAt);
            totalOrders++;

            LocalDateTime minute = createdAt.truncatedTo(ChronoUnit.MINUTES);

            String key = customerId + "|" + amount.stripTrailingZeros()
                    + "|" + minute;

            if (orderMap.containsKey(key)) {

                Order original = orderMap.get(key);
                duplicateCount++;

                System.out.println("\nDuplicate Found:");
                System.out.println("Original Order ID: " + original.orderId);
                System.out.println("Duplicate Order ID: " + order.orderId);
                System.out.println("Customer ID: " + customerId);
                System.out.println("Amount: " + amount);
                System.out.println("Created Minute: " + minute);

            } else {
                orderMap.put(key, order);
            }
        }

        scanner.close();

        System.out.println("\n--- DETECTION SUMMARY ---");
        System.out.println("Total Orders Checked: " + totalOrders);
        System.out.println("Duplicate Orders Found: " + duplicateCount);
        System.out.println("Unique Order Groups: " + orderMap.size());

        if (duplicateCount == 0) {
            System.out.println("No duplicate orders detected.");
        }
    }
}
