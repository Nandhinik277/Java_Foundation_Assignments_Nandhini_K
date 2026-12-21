
public class Set_3_Task_4_Sliding_Window_Delivery_Windows {

    public static void main(String[] args) {

        int[] parcelCounts = {
            120, 150, 180, 210, 240, 300,
            280, 260, 220, 190, 170, 160,
            200, 230, 250, 310, 350, 330,
            290, 270, 240, 210, 180, 140
        };

        int windowSize = 4;

        System.out.println("================================================");
        System.out.println(" DELIVERY WINDOW ANALYSIS SYSTEM");
        System.out.println("================================================");

        System.out.println("\nHOURLY PARCEL COUNTS");
        System.out.println("--------------------------------");

        for (int i = 0; i < parcelCounts.length; i++) {
            System.out.println(
                String.format("%02d:00", i) + " - "
                + parcelCounts[i] + " parcels"
            );
        }

        int windowSum = 0;

        for (int i = 0; i < windowSize; i++) {
            windowSum += parcelCounts[i];
        }

        int maxSum = windowSum;
        int maxStart = 0;

        for (int i = windowSize; i < parcelCounts.length; i++) {

            windowSum = windowSum
                    - parcelCounts[i - windowSize]
                    + parcelCounts[i];

            if (windowSum > maxSum) {
                maxSum = windowSum;
                maxStart = i - windowSize + 1;
            }
        }

        int maxEnd = maxStart + windowSize - 1;
        double maxAverage = (double) maxSum / windowSize;

        System.out.println("\nBUSIEST 4-HOUR DELIVERY WINDOW");
        System.out.println("--------------------------------");

        System.out.println("Starting Time: "
                + String.format("%02d:00", maxStart));

        System.out.println("Ending Time: "
                + String.format("%02d:00", maxEnd + 1));

        System.out.println("Total Parcels: " + maxSum);

        System.out.printf("Average Parcels Per Hour: %.2f%n",
                maxAverage);

        System.out.println("\n================================================");
        System.out.println(" DELIVERY WINDOW ANALYSIS COMPLETED");
        System.out.println("================================================");
    }
}
