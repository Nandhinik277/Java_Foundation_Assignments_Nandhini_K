
package Day_1_Problem_Solving_Techniques.Day_1_Set_1_Retail_Order_Desk.Task_2_Sorting;

import java.io.File;
import java.io.FileNotFoundException;
import java.util.ArrayList;
import java.util.Random;
import java.util.Scanner;

public class Set_1_Task_2_Sorting {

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
    }

    public static void main(String[] args) throws FileNotFoundException {

        ArrayList<Order> orders = loadOrders();

        System.out.println("TOTAL ORDERS LOADED: " + orders.size());
        printBubbleSortTrace(orders);

        ArrayList<Order> bubbleOrders = new ArrayList<>(orders);
        ArrayList<Order> mergeOrders = new ArrayList<>(orders);
        ArrayList<Order> builtInOrders = new ArrayList<>(orders);

        bubbleSort(bubbleOrders);
        mergeSort(mergeOrders);

        builtInOrders.sort((a, b) -> Double.compare(b.amount, a.amount));

        System.out.println("\n--- SORTING RESULTS (CSV DATA) ---");

        System.out.println("\nBubble Sort - Top 5 Orders:");
        displayOrders(bubbleOrders, 5);

        System.out.println("\nMerge Sort - Top 5 Orders:");
        displayOrders(mergeOrders, 5);

        System.out.println("\nBuilt-in Sort - Top 5 Orders:");
        displayOrders(builtInOrders, 5);

        ArrayList<Order> benchmarkData = generateOrders(10000);

        ArrayList<Order> bubbleTest = new ArrayList<>(benchmarkData);
        ArrayList<Order> mergeTest = new ArrayList<>(benchmarkData);
        ArrayList<Order> builtInTest = new ArrayList<>(benchmarkData);

        long startTime = System.nanoTime();
        bubbleSort(bubbleTest);
        long bubbleTime = System.nanoTime() - startTime;

        startTime = System.nanoTime();
        mergeSort(mergeTest);
        long mergeTime = System.nanoTime() - startTime;

        startTime = System.nanoTime();
        builtInTest.sort((a, b) -> Double.compare(b.amount, a.amount));
        long builtInTime = System.nanoTime() - startTime;

        System.out.println("\n--- PERFORMANCE COMPARISON ---");
        System.out.println("Benchmark Records: " + benchmarkData.size());

        System.out.printf("Bubble Sort: %.3f ms%n", bubbleTime / 1_000_000.0);
        System.out.printf("Merge Sort: %.3f ms%n", mergeTime / 1_000_000.0);
        System.out.printf("Built-in Sort: %.3f ms%n", builtInTime / 1_000_000.0);

        System.out.println("\n--- SORTING VERIFICATION ---");
        System.out.println("Bubble Sort: " + isSortedDescending(bubbleTest));
        System.out.println("Merge Sort: " + isSortedDescending(mergeTest));
        System.out.println("Built-in Sort: " + isSortedDescending(builtInTest));

        System.out.println("\nTime Complexity:");
        System.out.println("Bubble Sort: O(n^2)");
        System.out.println("Merge Sort: O(n log n)");
        System.out.println("Built-in Sort: O(n log n)");

        System.out.println("\nAll sorting methods completed.");
    }

    static ArrayList<Order> loadOrders() throws FileNotFoundException {

        ArrayList<Order> orders = new ArrayList<>();

        File file = new File("Day_1_Set_1_Retail_Order_Desk/orders.csv");
        Scanner scanner = new Scanner(file);

        while (scanner.hasNextLine()) {
            String line = scanner.nextLine().trim();

            if (line.isEmpty() || line.toLowerCase().startsWith("orderid,")) {
                continue;
            }

            String[] data = line.split(",");

            if (data.length == 4) {
                int orderId = Integer.parseInt(data[0]);
                String customerId = data[1];
                double amount = Double.parseDouble(data[2]);
                String createdAt = data[3];

                orders.add(new Order(orderId, customerId, amount, createdAt));
            }
        }

        scanner.close();
        return orders;
    }

    static void bubbleSort(ArrayList<Order> orders) {

        for (int i = 0; i < orders.size() - 1; i++) {

            boolean swapped = false;

            for (int j = 0; j < orders.size() - 1 - i; j++) {

                if (orders.get(j).amount < orders.get(j + 1).amount) {

                    Order temp = orders.get(j);
                    orders.set(j, orders.get(j + 1));
                    orders.set(j + 1, temp);

                    swapped = true;
                }
            }

            if (!swapped) {
                break;
            }
        }
    }

    static void mergeSort(ArrayList<Order> orders) {

        Order[] temporary = new Order[orders.size()];
        mergeSort(orders, temporary, 0, orders.size() - 1);
    }

    static void mergeSort(ArrayList<Order> orders, Order[] temporary,
                        int left, int right) {

        if (left >= right) {
            return;
        }

        int middle = left + (right - left) / 2;

        mergeSort(orders, temporary, left, middle);
        mergeSort(orders, temporary, middle + 1, right);

        merge(orders, temporary, left, middle, right);
    }

    static void merge(ArrayList<Order> orders, Order[] temporary,
                    int left, int middle, int right) {

        int i = left;
        int j = middle + 1;
        int k = left;

        while (i <= middle && j <= right) {

            if (orders.get(i).amount >= orders.get(j).amount) {
                temporary[k++] = orders.get(i++);
            } else {
                temporary[k++] = orders.get(j++);
            }
        }

        while (i <= middle) {
            temporary[k++] = orders.get(i++);
        }

        while (j <= right) {
            temporary[k++] = orders.get(j++);
        }

        for (int index = left; index <= right; index++) {
            orders.set(index, temporary[index]);
        }
    }

    static void displayOrders(ArrayList<Order> orders, int limit) {

        for (int i = 0; i < Math.min(limit, orders.size()); i++) {
            Order order = orders.get(i);

            System.out.printf("Order ID: %d | Customer: %s | Amount: %.2f%n",
                    order.orderId, order.customerId, order.amount);
        }
    }

    static void printBubbleSortTrace(ArrayList<Order> orders) {

        ArrayList<Order> sample = new ArrayList<>();

        for (int i = 0; i < Math.min(10, orders.size()); i++) {
            sample.add(orders.get(i));
        }

        System.out.println("\n--- BUBBLE SORT TRACE (FIRST 3 PASSES) ---");
        System.out.println("Initial amounts: " + getAmounts(sample));

        for (int pass = 1; pass <= 3 && pass < sample.size(); pass++) {

            for (int j = 0; j < sample.size() - pass; j++) {

                if (sample.get(j).amount < sample.get(j + 1).amount) {
                    Order temp = sample.get(j);
                    sample.set(j, sample.get(j + 1));
                    sample.set(j + 1, temp);
                }
            }

            System.out.println("Pass " + pass + ": " + getAmounts(sample));
        }
    }

    static String getAmounts(ArrayList<Order> orders) {

        String result = "";

        for (int i = 0; i < orders.size(); i++) {
            result += String.format("%.0f", orders.get(i).amount);

            if (i < orders.size() - 1) {
                result += ", ";
            }
        }

        return result;
    }

    static ArrayList<Order> generateOrders(int count) {

        ArrayList<Order> orders = new ArrayList<>();
        Random random = new Random(42);

        for (int i = 0; i < count; i++) {

            int orderId = 20000 + i;
            String customerId = "C" + (i % 100 + 1);
            double amount = 100 + random.nextInt(9900) + random.nextDouble();

            orders.add(new Order(orderId, customerId, amount,
                    "2026-12-17T10:00:00"));
        }

        return orders;
    }

    static boolean isSortedDescending(ArrayList<Order> orders) {

        for (int i = 0; i < orders.size() - 1; i++) {

            if (orders.get(i).amount < orders.get(i + 1).amount) {
                return false;
            }
        }

        return true;
    }
}
