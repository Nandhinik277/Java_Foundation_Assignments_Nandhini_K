
package Day_1_Problem_Solving_Techniques.Day_1_Set_3_Hospital_Appointment_Desk.Task_2_Sorting;

import java.util.Random;

public class Set_3_Task_2_Sorting {

    private static final int TOTAL_APPOINTMENTS = 1000;

    static class Appointment {

        int appointmentId;
        int urgencyLevel;
        int arrivalTime;

        Appointment(int appointmentId, int urgencyLevel, int arrivalTime) {
            this.appointmentId = appointmentId;
            this.urgencyLevel = urgencyLevel;
            this.arrivalTime = arrivalTime;
        }
    }

    public static int compareAppointments(Appointment first, Appointment second) {

        if (first.urgencyLevel != second.urgencyLevel) {
            return first.urgencyLevel - second.urgencyLevel;
        }

        return first.arrivalTime - second.arrivalTime;
    }

    public static long swap(Appointment[] appointments, int first, int second) {

        if (first == second) {
            return 0;
        }

        Appointment temp = appointments[first];
        appointments[first] = appointments[second];
        appointments[second] = temp;

        return 1;
    }

    public static long selectionSort(Appointment[] appointments) {

        long swaps = 0;

        for (int i = 0; i < appointments.length - 1; i++) {

            int minimumIndex = i;

            for (int j = i + 1; j < appointments.length; j++) {

                if (compareAppointments(
                        appointments[j], appointments[minimumIndex]) < 0) {

                    minimumIndex = j;
                }
            }

            swaps += swap(appointments, i, minimumIndex);
        }

        return swaps;
    }


    public static long quickSort(
            Appointment[] appointments, int low, int high) {

        if (low >= high) {
            return 0;
        }

        long swaps = 0;

        int pivotIndex = partition(appointments, low, high);

        swaps += partitionSwaps;

        partitionSwaps = 0;

        swaps += quickSort(appointments, low, pivotIndex - 1);
        swaps += quickSort(appointments, pivotIndex + 1, high);

        return swaps;
    }

    private static long partitionSwaps = 0;

    public static int partition(
            Appointment[] appointments, int low, int high) {

        Appointment pivot = appointments[high];

        int i = low - 1;

        for (int j = low; j < high; j++) {

            if (compareAppointments(appointments[j], pivot) <= 0) {

                i++;
                partitionSwaps += swap(appointments, i, j);
            }
        }

        partitionSwaps += swap(appointments, i + 1, high);

        return i + 1;
    }

    public static String formatTime(int minutes) {

        int hours = minutes / 60;
        int remainingMinutes = minutes % 60;

        return String.format("%02d:%02d", hours, remainingMinutes);
    }

    public static void displayAppointments(Appointment[] appointments) {

        System.out.printf("%-18s %-15s %-15s%n",
                "Appointment ID", "Urgency", "Arrival Time");

        for (int i = 0; i < Math.min(10, appointments.length); i++) {

            Appointment appointment = appointments[i];

            System.out.printf("%-18d %-15d %-15s%n",
                    appointment.appointmentId,
                    appointment.urgencyLevel,
                    formatTime(appointment.arrivalTime));
        }
    }

    public static boolean isSorted(Appointment[] appointments) {

        for (int i = 1; i < appointments.length; i++) {

            if (compareAppointments(
                    appointments[i - 1], appointments[i]) > 0) {

                return false;
            }
        }

        return true;
    }

    public static void main(String[] args) {

        Appointment[] selectionAppointments =
                new Appointment[TOTAL_APPOINTMENTS];

        Appointment[] quickAppointments =
                new Appointment[TOTAL_APPOINTMENTS];

        Random random = new Random(42);

        for (int i = 0; i < TOTAL_APPOINTMENTS; i++) {

            int appointmentId = 1001 + i;
            int urgencyLevel = 1 + random.nextInt(5);
            int arrivalTime = 8 * 60 + random.nextInt(9 * 60);

            selectionAppointments[i] =
                    new Appointment(appointmentId, urgencyLevel, arrivalTime);

            quickAppointments[i] =
                    new Appointment(appointmentId, urgencyLevel, arrivalTime);
        }

        long selectionStart = System.nanoTime();

        long selectionSwaps = selectionSort(selectionAppointments);

        long selectionEnd = System.nanoTime();

        long quickStart = System.nanoTime();

        partitionSwaps = 0;

        long quickSwaps = quickSort(
                quickAppointments, 0, quickAppointments.length - 1);

        long quickEnd = System.nanoTime();

        long selectionTime = selectionEnd - selectionStart;
        long quickTime = quickEnd - quickStart;

        System.out.println("==============================================");
        System.out.println("       HOSPITAL APPOINTMENT SORTING");
        System.out.println("==============================================");

        System.out.println("Total Appointments : " + TOTAL_APPOINTMENTS);

        System.out.println("\n------------- SELECTION SORT ----------------");

        System.out.println("Total Swaps        : " + selectionSwaps);
        System.out.println("Execution Time     : " + selectionTime + " ns");
        System.out.println("Sorting Verified   : "
                + isSorted(selectionAppointments));

        System.out.println("\nFirst 10 Appointments:");

        displayAppointments(selectionAppointments);

        System.out.println("\n------------- QUICK SORT -------------------");

        System.out.println("Total Swaps        : " + quickSwaps);
        System.out.println("Execution Time     : " + quickTime + " ns");
        System.out.println("Sorting Verified   : "
                + isSorted(quickAppointments));

        System.out.println("\nFirst 10 Appointments:");

        displayAppointments(quickAppointments);

        System.out.println("\n------------- PERFORMANCE COMPARISON -------");

        System.out.println("Selection Sort Swaps : " + selectionSwaps);
        System.out.println("Quick Sort Swaps     : " + quickSwaps);

        System.out.println("Selection Sort Time  : " + selectionTime + " ns");
        System.out.println("Quick Sort Time      : " + quickTime + " ns");

        if (selectionTime < quickTime) {
            System.out.println("Result: Selection Sort was faster in this run.");
        } else if (quickTime < selectionTime) {
            System.out.println("Result: Quick Sort was faster in this run.");
        } else {
            System.out.println("Result: Both algorithms took equal time.");
        }

        System.out.println("==============================================");
    }
}
