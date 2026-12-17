
package Day_1_Problem_Solving_Techniques.Day_1_Set_1_Retail_Order_Desk.Task_1_Searching;

import java.io.File;
import java.util.ArrayList;
import java.util.Scanner;

public class Set_1_Task_1_Searching {

    static class Order {
        int orderId;
        String customerId;
        double amount;
        String createdAt;

        Order(int orderId, String customerId, double amount, String createdAt) {
            this.orderId = orderId;
            this.customerId = customerId;
            this.amount = amount;
            this.createdAt = createdAt;
        }

        public String toString() {
            return "Order ID: " + orderId +
                ", Customer ID: " + customerId +
            ", Amount: " + amount +
                ", Created At: " + createdAt;
        }
    }

    // Load orders from CSV
    static ArrayList<Order> loadOrders() throws Exception {
        ArrayList<Order> orders = new ArrayList<>();

        Scanner file = new Scanner(new File(
            "Day_1_Set_1_Retail_Order_Desk/orders.csv"));

        while (file.hasNextLine()) {
            String line = file.nextLine().trim();

            if (line.isEmpty() || line.toLowerCase().startsWith("orderid,")) {
                continue;
            }

            String[] data = line.split(",", -1);

            if (data.length != 4) {
                System.out.println("Skipping invalid row: " + line);
                continue;
            }

            orders.add(new Order(
                Integer.parseInt(data[0].trim()),
                data[1].trim(),
                Double.parseDouble(data[2].trim()),
                data[3].trim()
            ));
        }

        file.close();
        return orders;
    }

    // Linear Search - O(n)
    static Order linearSearch(ArrayList<Order> orders, int id) {
        for (Order order : orders) {
            if (order.orderId == id) {
                return order;
            }
        }
        return null;
    }

    // Binary Search - O(log n)
    static Order binarySearch(ArrayList<Order> orders, int id) {
        int low = 0;
        int high = orders.size() - 1;

        while (low <= high) {
            int mid = low + (high - low) / 2;

            if (orders.get(mid).orderId == id) {
                return orders.get(mid);
            } else if (orders.get(mid).orderId < id) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return null;
    }

    // Generate separate benchmark data
    static ArrayList<Order> generateOrders() {
        ArrayList<Order> orders = new ArrayList<>();

        for (int i = 1; i <= 50000; i++) {
            orders.add(new Order(
                20000 + i,
                "C" + i,
                500 + i,
                "2026-12-17T10:00:00"
            ));
        }

        return orders;
    }

    public static void main(String[] args) throws Exception {

        ArrayList<Order> orders = loadOrders();

        System.out.println("TOTAL ORDERS LOADED: " + orders.size());

        Scanner input = new Scanner(System.in);

        System.out.print("\nEnter Order ID: ");
        int key = input.nextInt();

        System.out.println("\n--- LINEAR SEARCH ---");
        Order linearResult = linearSearch(orders, key);
        System.out.println(linearResult != null ? linearResult : "Order not found");

        // Prepare sorted data for Binary Search
        ArrayList<Order> sortedOrders = new ArrayList<>(orders);
        sortedOrders.sort((a, b) -> Integer.compare(a.orderId, b.orderId));

        System.out.println("\n--- BINARY SEARCH ---");
        Order binaryResult = binarySearch(sortedOrders, key);
        System.out.println(binaryResult != null ? binaryResult : "Order not found");

        // Benchmark both algorithms
        ArrayList<Order> testOrders = generateOrders();

        int searchId = 70000;
        int repetitions = 1000;
        int foundCount = 0;

        for (int i = 0; i < 100; i++) {
            linearSearch(testOrders, searchId);
            binarySearch(testOrders, searchId);
        }

        long start = System.nanoTime();

        for (int i = 0; i < repetitions; i++) {
            if (linearSearch(testOrders, searchId) != null) {
                foundCount++;
            }
        }

        long linearTime = System.nanoTime() - start;

        start = System.nanoTime();

        for (int i = 0; i < repetitions; i++) {
            if (binarySearch(testOrders, searchId) != null) {
                foundCount++;
            }
        }

        long binaryTime = System.nanoTime() - start;

        System.out.println("\n--- PERFORMANCE COMPARISON ---");
        System.out.println("Benchmark Records: " + testOrders.size());
        System.out.println("Search Repetitions: " + repetitions);
        System.out.println("Searching Order ID: " + searchId);

        System.out.printf("Linear Search: %.3f ms%n",
                linearTime / 1_000_000.0);

        System.out.printf("Binary Search: %.3f ms%n",
                binaryTime / 1_000_000.0);

        System.out.println("\nTime Complexity:");
        System.out.println("Linear Search: O(n)");
        System.out.println("Binary Search: O(log n)");

        System.out.println("\nBoth searching algorithms completed.");

        input.close();
    }
}
