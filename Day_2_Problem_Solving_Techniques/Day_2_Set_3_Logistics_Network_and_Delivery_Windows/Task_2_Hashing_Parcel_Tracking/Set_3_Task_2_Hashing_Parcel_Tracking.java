
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;

public class Set_3_Task_2_Hashing_Parcel_Tracking {

    public static void main(String[] args) {

        String[][] scanRecords = {
            {"TRK100", "H01"},
            {"TRK200", "H02"},
            {"TRK100", "H01"},
            {"TRK100", "H03"},
            {"TRK300", "H02"},
            {"TRK200", "H02"},
            {"TRK400", "H04"},
            {"TRK300", "H01"},
            {"TRK400", "H04"}
        };

        HashMap<String, HashSet<String>> hubScans = new HashMap<>();

        System.out.println("================================================");
        System.out.println(" LOGISTICS PARCEL TRACKING SYSTEM");
        System.out.println("================================================");

        System.out.println("\nPARCEL SCAN RECORDS");
        System.out.println("--------------------------------");

        for (String[] record : scanRecords) {

            String trackingNumber = record[0];
            String hubCode = record[1];

            hubScans.putIfAbsent(hubCode, new HashSet<>());

            HashSet<String> trackingNumbers = hubScans.get(hubCode);

            System.out.println("Tracking Number: " + trackingNumber
                    + " | Hub: " + hubCode);

            if (!trackingNumbers.add(trackingNumber)) {
                System.out.println("Duplicate scan detected!");
            }
        }

        System.out.println("\nHUB-WISE TRACKING SUMMARY");
        System.out.println("--------------------------------");

        for (Map.Entry<String, HashSet<String>> entry : hubScans.entrySet()) {
            System.out.println(entry.getKey() + " -> " + entry.getValue());
        }

        System.out.println("\nDUPLICATE PARCEL SCANS");
        System.out.println("--------------------------------");

        boolean duplicateFound = false;

        HashMap<String, HashSet<String>> duplicateScans = new HashMap<>();

        for (String[] record : scanRecords) {

            String trackingNumber = record[0];
            String hubCode = record[1];

            duplicateScans.putIfAbsent(hubCode, new HashSet<>());

            if (!duplicateScans.get(hubCode).add(trackingNumber)) {
                System.out.println("Tracking Number: " + trackingNumber
                        + " | Hub: " + hubCode);
                duplicateFound = true;
            }
        }

        if (!duplicateFound) {
            System.out.println("No duplicate scans found.");
        }

        System.out.println("\n================================================");
        System.out.println(" PARCEL TRACKING ANALYSIS COMPLETED");
        System.out.println("================================================");
    }
}
