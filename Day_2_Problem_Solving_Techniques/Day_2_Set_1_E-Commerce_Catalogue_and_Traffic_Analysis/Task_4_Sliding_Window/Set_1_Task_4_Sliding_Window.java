
public class Set_1_Task_4_Sliding_Window {

    public static void main(String[] args) {


        int[] requests = {
            120, 150, 180, 200, 250, 300,
            450, 500, 600, 700, 650, 550,
            400, 350, 300, 280, 320, 450,
            600, 750, 800, 700, 500, 300
        };

        int windowSize = 3;

        System.out.println("================================================");
        System.out.println(" E-COMMERCE TRAFFIC ANALYSIS SYSTEM");
        System.out.println("================================================");


        System.out.println("\nHOURLY REQUEST DATA");
        System.out.println("--------------------------------");

        for (int i = 0; i < requests.length; i++) {

            System.out.printf(
                "%02d:00 - %02d:00 : %d requests%n",
                i, i + 1, requests[i]
            );
        }

        int currentSum = 0;

        for (int i = 0; i < windowSize; i++) {
            currentSum += requests[i];
        }

        int maxSum = currentSum;
        int maxStart = 0;

        System.out.println("\nSLIDING WINDOW ANALYSIS");
        System.out.println("--------------------------------");

        System.out.printf(
            "Window %02d:00 - %02d:00 : %d requests%n",
            0, windowSize, currentSum
        );

        for (int i = windowSize; i < requests.length; i++) {

            currentSum = currentSum - requests[i - windowSize] + requests[i];

            int startHour = i - windowSize + 1;
            int endHour = i + 1;

            System.out.printf(
                "Window %02d:00 - %02d:00 : %d requests%n",
                startHour, endHour, currentSum
            );

            if (currentSum > maxSum) {

                maxSum = currentSum;
                maxStart = startHour;
            }
        }

        int maxEnd = maxStart + windowSize;

        System.out.println("\nBUSIEST 3-HOUR WINDOW");
        System.out.println("--------------------------------");

        System.out.println(
            "Starting Time : " + String.format("%02d:00", maxStart)
        );

        System.out.println(
            "Ending Time   : " + String.format("%02d:00", maxEnd)
        );

        System.out.println(
            "Total Requests: " + maxSum
        );

        System.out.println(
            "Average Requests Per Hour: "
            + (maxSum / windowSize)
        );

        System.out.println("\n================================================");
        System.out.println(" TRAFFIC ANALYSIS COMPLETED SUCCESSFULLY");
        System.out.println("================================================");
    }
}
