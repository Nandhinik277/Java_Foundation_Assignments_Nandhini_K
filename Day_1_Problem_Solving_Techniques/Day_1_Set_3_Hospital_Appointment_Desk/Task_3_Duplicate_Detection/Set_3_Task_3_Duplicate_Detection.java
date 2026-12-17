
package Day_1_Problem_Solving_Techniques.Day_1_Set_3_Hospital_Appointment_Desk.Task_3_Duplicate_Detection;

import java.util.HashSet;
import java.util.Random;
import java.util.Set;

public class Set_3_Task_3_Duplicate_Detection {

    private static final int TOTAL_BOOKINGS = 20000;
    private static final int UNIQUE_BOOKINGS = 18000;

    static class Booking {

        int patientId;
        String appointmentSlot;

        Booking(int patientId, String appointmentSlot) {
            this.patientId = patientId;
            this.appointmentSlot = appointmentSlot;
        }

        public String getBookingKey() {
            return patientId + "|" + appointmentSlot;
        }
    }

    public static void main(String[] args) {

        Booking[] bookings = new Booking[TOTAL_BOOKINGS];

        String[] availableSlots = {
            "09:00 AM",
            "10:00 AM",
            "11:00 AM",
            "12:00 PM",
            "02:00 PM",
            "03:00 PM"
        };

        Random random = new Random(42);

        for (int i = 0; i < UNIQUE_BOOKINGS; i++) {

            int patientId = 100001 + i;

            String appointmentSlot =
                    availableSlots[random.nextInt(availableSlots.length)];

            bookings[i] = new Booking(patientId, appointmentSlot);
        }

        for (int i = UNIQUE_BOOKINGS; i < TOTAL_BOOKINGS; i++) {

            int existingIndex = random.nextInt(UNIQUE_BOOKINGS);

            Booking existingBooking = bookings[existingIndex];

            bookings[i] = new Booking(
                    existingBooking.patientId,
                    existingBooking.appointmentSlot
            );
        }

        Set<String> bookedSlots = new HashSet<>();

        int duplicateCount = 0;
        int uniqueCount = 0;
        int displayedDuplicates = 0;

        System.out.println("==============================================");
        System.out.println("     HOSPITAL APPOINTMENT DUPLICATE CHECK");
        System.out.println("==============================================");

        System.out.println("Total Booking Records : " + TOTAL_BOOKINGS);

        System.out.println("\n------------- DUPLICATE BOOKINGS ------------");

        for (Booking booking : bookings) {

            String bookingKey = booking.getBookingKey();

            if (!bookedSlots.add(bookingKey)) {

                duplicateCount++;

                if (displayedDuplicates < 5) {

                    System.out.println(
                            "Patient ID: " + booking.patientId
                            + " | Slot: " + booking.appointmentSlot
                            + " | Status: Duplicate"
                    );

                    displayedDuplicates++;
                }

            } else {
                uniqueCount++;
            }
        }

        System.out.println("\n------------- DETECTION SUMMARY -------------");

        System.out.println("Total Booking Records : " + TOTAL_BOOKINGS);
        System.out.println("Unique Bookings       : " + uniqueCount);
        System.out.println("Duplicate Bookings    : " + duplicateCount);

        System.out.println("\n------------- DATA STRUCTURE ----------------");

        System.out.println("Data Structure        : HashSet");
        System.out.println("Duplicate Check       : Patient ID + Slot");
        System.out.println("Average Lookup Time   : O(1)");
        System.out.println("Average Insert Time   : O(1)");

        System.out.println("\n------------- FINAL RESULT ------------------");

        if (duplicateCount > 0) {
            System.out.println("Duplicate appointments detected successfully.");
        } else {
            System.out.println("No duplicate appointments found.");
        }

        System.out.println("==============================================");
    }
}
