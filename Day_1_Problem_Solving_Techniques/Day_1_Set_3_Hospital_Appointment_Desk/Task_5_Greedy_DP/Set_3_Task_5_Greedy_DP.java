
package Day_1_Problem_Solving_Techniques.Day_1_Set_3_Hospital_Appointment_Desk.Task_5_Greedy_DP;

import java.util.Arrays;
import java.util.Comparator;

class Appointment {
    int appointmentId;
    int startTime;
    int endTime;

    Appointment(int appointmentId, int startTime, int endTime) {
        this.appointmentId = appointmentId;
        this.startTime = startTime;
        this.endTime = endTime;
    }
}

public class Set_3_Task_5_Greedy_DP {

    static Appointment[] appointments = {
        new Appointment(101, 540, 600),
        new Appointment(102, 570, 630),
        new Appointment(103, 600, 660),
        new Appointment(104, 630, 690),
        new Appointment(105, 660, 720),
        new Appointment(106, 550, 580),
        new Appointment(107, 580, 620),
        new Appointment(108, 620, 680),
        new Appointment(109, 690, 750),
        new Appointment(110, 700, 760)
    };

    static Appointment[] sortByEndTime() {
        Appointment[] sorted = appointments.clone();

        Arrays.sort(sorted, Comparator
                .comparingInt((Appointment a) -> a.endTime)
                .thenComparingInt(a -> a.startTime));

        return sorted;
    }

    static int findPreviousCompatible(Appointment[] sorted, int index) {
        int low = 0;
        int high = index - 1;
        int result = -1;

        while (low <= high) {
            int mid = low + (high - low) / 2;

            if (sorted[mid].endTime <= sorted[index].startTime) {
                result = mid;
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return result;
    }

    static void dynamicProgramming() {
        Appointment[] sorted = sortByEndTime();
        int n = sorted.length;

        int[] dp = new int[n + 1];
        boolean[] selected = new boolean[n];

        for (int i = 1; i <= n; i++) {
            int previous = findPreviousCompatible(sorted, i - 1);

            int include = 1 + dp[previous + 1];
            int exclude = dp[i - 1];

            dp[i] = Math.max(include, exclude);
        }

        int i = n;

        while (i > 0) {
            int previous = findPreviousCompatible(sorted, i - 1);
            int include = 1 + dp[previous + 1];

            if (include > dp[i - 1]) {
                selected[i - 1] = true;
                i = previous + 1;
            } else {
                i--;
            }
        }

        System.out.println("\nDynamic Programming Result:");
        System.out.println("Selected Appointments:");

        for (i = 0; i < n; i++) {
            if (selected[i]) {
                System.out.println("Appointment " + sorted[i].appointmentId
                        + " (" + formatTime(sorted[i].startTime)
                        + " - " + formatTime(sorted[i].endTime) + ")");
            }
        }

        System.out.println("Maximum appointments: " + dp[n]);
    }

    static void greedyApproach() {
        Appointment[] sorted = sortByEndTime();

        int count = 0;
        int lastEndTime = -1;

        System.out.println("\nGreedy Algorithm Result:");
        System.out.println("Selected Appointments:");

        for (Appointment appointment : sorted) {
            if (appointment.startTime >= lastEndTime) {
                System.out.println("Appointment " + appointment.appointmentId
                        + " (" + formatTime(appointment.startTime)
                        + " - " + formatTime(appointment.endTime) + ")");

                count++;
                lastEndTime = appointment.endTime;
            }
        }

        System.out.println("Maximum appointments: " + count);
    }

    static String formatTime(int minutes) {
        return String.format("%02d:%02d", minutes / 60, minutes % 60);
    }

    public static void main(String[] args) {

        System.out.println("==============================================");
        System.out.println("       HOSPITAL APPOINTMENT SCHEDULING");
        System.out.println("==============================================");

        System.out.println("\nAvailable Appointments:");

        for (Appointment appointment : appointments) {
            System.out.println("Appointment " + appointment.appointmentId
                    + " (" + formatTime(appointment.startTime)
                    + " - " + formatTime(appointment.endTime) + ")");
        }

        dynamicProgramming();
        greedyApproach();

        System.out.println("\n==============================================");
    }
}
