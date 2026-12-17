
package Day_1_Problem_Solving_Techniques.Day_1_Set_3_Hospital_Appointment_Desk.Task_1_Searching;

import java.util.Random;

public class Set_3_Task_1_Searching {

    private static final int TOTAL_PATIENTS = 20000;
    private static final int TOTAL_LOOKUPS = 1000;

    public static int linearSearch(int[] patientIds, int targetId) {

        for (int i = 0; i < patientIds.length; i++) {
            if (patientIds[i] == targetId) {
                return i;
            }
        }

        return -1;
    }

    public static int binarySearch(int[] patientIds, int targetId) {

        int left = 0;
        int right = patientIds.length - 1;

        while (left <= right) {

            int middle = left + (right - left) / 2;

            if (patientIds[middle] == targetId) {
                return middle;
            }

            if (patientIds[middle] < targetId) {
                left = middle + 1;
            } else {
                right = middle - 1;
            }
        }

        return -1;
    }

    public static void main(String[] args) {

        int[] patientIds = new int[TOTAL_PATIENTS];
        int[] searchIds = new int[TOTAL_LOOKUPS];

        Random random = new Random(42);

        for (int i = 0; i < TOTAL_PATIENTS; i++) {
            patientIds[i] = 100001 + i;
        }

     
        for (int i = 0; i < TOTAL_LOOKUPS; i++) {

            if (i % 5 == 0) {
                searchIds[i] = 200001 + random.nextInt(10000);
            } else {
                searchIds[i] = patientIds[random.nextInt(TOTAL_PATIENTS)];
            }
        }

        int linearFound = 0;
        int binaryFound = 0;

        long linearStart = System.nanoTime();

        for (int id : searchIds) {
            if (linearSearch(patientIds, id) != -1) {
                linearFound++;
            }
        }

        long linearEnd = System.nanoTime();

        long binaryStart = System.nanoTime();

        for (int id : searchIds) {
            if (binarySearch(patientIds, id) != -1) {
                binaryFound++;
            }
        }

        long binaryEnd = System.nanoTime();

        long linearTime = linearEnd - linearStart;
        long binaryTime = binaryEnd - binaryStart;

   
        System.out.println("==============================================");
        System.out.println("       HOSPITAL PATIENT RECORD SEARCH");
        System.out.println("==============================================");

        System.out.println("Total Patient Records : " + TOTAL_PATIENTS);
        System.out.println("Total Search Lookups  : " + TOTAL_LOOKUPS);

        System.out.println("\n------------- LINEAR SEARCH ----------------");
        System.out.println("Successful Searches   : " + linearFound);
        System.out.println("Unsuccessful Searches : "
                + (TOTAL_LOOKUPS - linearFound));
        System.out.println("Execution Time        : "
                + linearTime + " ns");

        System.out.println("\n------------- BINARY SEARCH ---------------");
        System.out.println("Successful Searches   : " + binaryFound);
        System.out.println("Unsuccessful Searches : "
                + (TOTAL_LOOKUPS - binaryFound));
        System.out.println("Execution Time        : "
                + binaryTime + " ns");

        System.out.println("\n------------- PERFORMANCE COMPARISON ------");

        System.out.println("Linear Search Time : " + linearTime + " ns");
        System.out.println("Binary Search Time : " + binaryTime + " ns");

        if (binaryTime < linearTime) {
            System.out.println("Result: Binary Search is faster.");
        } else if (linearTime < binaryTime) {
            System.out.println("Result: Linear Search is faster.");
        } else {
            System.out.println("Result: Both took equal time.");
        }

        System.out.println("==============================================");
    }
}
