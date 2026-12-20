
import java.util.HashMap;

class HashNode {
    String sku;
    String product;
    HashNode next;

    HashNode(String sku, String product) {
        this.sku = sku;
        this.product = product;
        this.next = null;
    }
}

class CustomHashTable {

    private HashNode[] table;
    private int capacity;

    CustomHashTable(int capacity) {
        this.capacity = capacity;
        table = new HashNode[capacity];
    }

  
    private int hashFunction(String sku) {
        int number = Integer.parseInt(sku.substring(3));
        return number % capacity;
    }

    void insert(String sku, String product) {

        int index = hashFunction(sku);

        HashNode newNode = new HashNode(sku, product);

        if (table[index] == null) {
            table[index] = newNode;
        } else {
            newNode.next = table[index];
            table[index] = newNode;
        }
    }

    String search(String sku) {

        int index = hashFunction(sku);

        HashNode current = table[index];

        while (current != null) {

            if (current.sku.equals(sku)) {
                return current.product;
            }

            current = current.next;
        }

        return null;
    }

    void displayBucket(int index) {

        HashNode current = table[index];

        System.out.print("Bucket " + index + ": ");

        while (current != null) {
            System.out.print(current.sku + " -> ");
            current = current.next;
        }

        System.out.println("null");
    }

    int getBucketIndex(String sku) {
        return hashFunction(sku);
    }
}

public class Set_1_Task_2_Hashing_HashMap {

    public static void main(String[] args) {

        final int TOTAL_SKUS = 100000;
        final int TABLE_SIZE = 1009;
        final int TOTAL_LOOKUPS = 100000;
        final int ROUNDS = 5;

        CustomHashTable customTable =
                new CustomHashTable(TABLE_SIZE);

        HashMap<String, String> hashMap =
                new HashMap<>(131072);

        System.out.println("================================================");
        System.out.println(" E-COMMERCE SKU LOOKUP SYSTEM");
        System.out.println("================================================");

        System.out.println("\nPART A: CUSTOM HASH TABLE");
        System.out.println("--------------------------------");

        for (int i = 0; i < TOTAL_SKUS; i++) {

            String sku = "SKU" + (100000 + i);
            String product = "Product_" + i;

            customTable.insert(sku, product);
        }

        System.out.println("Total SKUs inserted: " + TOTAL_SKUS);
        System.out.println("Collision handling: Separate Chaining");

        System.out.println("\nCOLLISION DEMONSTRATION");
        System.out.println("--------------------------------");

        String sku1 = "SKU100001";
        String sku2 = "SKU101010";

        int index1 = customTable.getBucketIndex(sku1);
        int index2 = customTable.getBucketIndex(sku2);

        System.out.println(sku1 + " -> Bucket " + index1);
        System.out.println(sku2 + " -> Bucket " + index2);

        if (index1 == index2) {
            System.out.println("Collision detected successfully!");
            customTable.displayBucket(index1);
        }

        System.out.println("\nCUSTOM HASH TABLE SEARCH");
        System.out.println("--------------------------------");

        String searchSKU = "SKU100500";

        String customResult = customTable.search(searchSKU);

        if (customResult != null) {
            System.out.println("SKU Found: " + searchSKU);
            System.out.println("Product: " + customResult);
        } else {
            System.out.println("SKU Not Found: " + searchSKU);
        }

        System.out.println("\nPART B: JAVA BUILT-IN HASHMAP");
        System.out.println("--------------------------------");

        for (int i = 0; i < TOTAL_SKUS; i++) {

            String sku = "SKU" + (100000 + i);
            String product = "Product_" + i;

            hashMap.put(sku, product);
        }

        System.out.println("Total SKUs inserted: " + hashMap.size());

        String mapResult = hashMap.get(searchSKU);

        if (mapResult != null) {
            System.out.println("SKU Found: " + searchSKU);
            System.out.println("Product: " + mapResult);
        } else {
            System.out.println("SKU Not Found: " + searchSKU);
        }

        System.out.println("\nPART C: LOOKUP PERFORMANCE COMPARISON");
        System.out.println("--------------------------------");

        String[] searchKeys = new String[TOTAL_LOOKUPS];

        for (int i = 0; i < TOTAL_LOOKUPS; i++) {
            searchKeys[i] =
                    "SKU" + (100000 + (i % TOTAL_SKUS));
        }

        for (int round = 0; round < 2; round++) {

            for (String key : searchKeys) {
                customTable.search(key);
                hashMap.get(key);
            }
        }

        long customChecksum = 0;
        long mapChecksum = 0;

        long customStart = System.nanoTime();

        for (int round = 0; round < ROUNDS; round++) {

            for (String key : searchKeys) {

                String result = customTable.search(key);

                if (result != null) {
                    customChecksum += result.hashCode();
                }
            }
        }

        long customEnd = System.nanoTime();

        long mapStart = System.nanoTime();

        for (int round = 0; round < ROUNDS; round++) {

            for (String key : searchKeys) {

                String result = hashMap.get(key);

                if (result != null) {
                    mapChecksum += result.hashCode();
                }
            }
        }

        long mapEnd = System.nanoTime();

        long customTime = customEnd - customStart;
        long mapTime = mapEnd - mapStart;

        System.out.println("Total SKUs: " + TOTAL_SKUS);
        System.out.println("Lookups per round: " + TOTAL_LOOKUPS);
        System.out.println("Benchmark rounds: " + ROUNDS);
        System.out.println("Total lookups per implementation: "
                + (TOTAL_LOOKUPS * ROUNDS));

        System.out.println("\nCustom Hash Table Time: "
                + customTime / 1000000.0 + " ms");

        System.out.println("Java HashMap Time: "
                + mapTime / 1000000.0 + " ms");

        System.out.println("\nCustom Hash Table Checksum: "
                + customChecksum);

        System.out.println("HashMap Checksum: "
                + mapChecksum);

        System.out.println("\n================================================");
        System.out.println(" SKU LOOKUP ANALYSIS COMPLETED");
        System.out.println("================================================");
    }
}
