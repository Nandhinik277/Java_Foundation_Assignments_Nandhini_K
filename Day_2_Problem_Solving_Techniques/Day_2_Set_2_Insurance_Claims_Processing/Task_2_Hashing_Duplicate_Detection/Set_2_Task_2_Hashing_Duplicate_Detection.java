
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Scanner;
import java.util.Set;

class ClaimRecord {

    String policyNumber;
    String incidentDate;

    ClaimRecord(String policyNumber, String incidentDate) {
        this.policyNumber = policyNumber;
        this.incidentDate = incidentDate;
    }

    String getNormalizedKey() {

        String normalizedPolicy =
            policyNumber.replaceAll("\\s+", "").toUpperCase();

        String normalizedDate =
            incidentDate.trim();

        return normalizedPolicy + "|" + normalizedDate;
    }
}

public class Set_2_Task_2_Hashing_Duplicate_Detection {

    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);

        Set<String> uniqueClaims = new HashSet<>();
        Map<String, Integer> claimFrequency = new HashMap<>();

        System.out.println("================================================");
        System.out.println(" INSURANCE CLAIM DUPLICATE DETECTION SYSTEM");
        System.out.println("================================================");

        System.out.print("\nEnter number of claims: ");

        int count = scanner.nextInt();
        scanner.nextLine();

        if (count < 0) {
            System.out.println("Invalid number of claims.");
            scanner.close();
            return;
        }

        int duplicateCount = 0;
        int uniqueCount = 0;

        System.out.println("\nCLAIM REGISTRATION");
        System.out.println("--------------------------------");

        for (int i = 0; i < count; i++) {

            System.out.println("\nClaim " + (i + 1));

            System.out.print("Enter Policy Number: ");
            String policy = scanner.nextLine();

            System.out.print("Enter Incident Date (YYYY-MM-DD): ");
            String date = scanner.nextLine();

            ClaimRecord claim = new ClaimRecord(policy, date);

            String key = claim.getNormalizedKey();

            if (uniqueClaims.add(key)) {

                uniqueCount++;

                claimFrequency.put(key, 1);

                System.out.println("New claim registered successfully.");

            } else {

                duplicateCount++;

                claimFrequency.put(
                    key,
                    claimFrequency.get(key) + 1
                );

                System.out.println("Duplicate claim detected!");
                System.out.println("Normalized Key: " + key);
            }
        }

        System.out.println("\nCLAIM DETECTION SUMMARY");
        System.out.println("--------------------------------");

        System.out.println("Total Claims Received: " + count);
        System.out.println("Unique Claims: " + uniqueCount);
        System.out.println("Duplicate Claims: " + duplicateCount);

        System.out.println("\nUNIQUE CLAIM RECORDS");
        System.out.println("--------------------------------");

        if (uniqueClaims.isEmpty()) {

            System.out.println("No claims available.");

        } else {

            for (String key : uniqueClaims) {

                System.out.println(
                    key + " | Submissions: " + claimFrequency.get(key)
                );
            }
        }

        System.out.println("\nHASH COLLISION EXPLANATION");
        System.out.println("--------------------------------");

        System.out.println(
            "Different keys may produce the same hash value."
        );

        System.out.println(
            "Java HashMap handles collisions internally."
        );

        System.out.println(
            "It uses hash values and key equality to identify records."
        );

        System.out.println("\n================================================");
        System.out.println(" DUPLICATE CLAIM ANALYSIS COMPLETED");
        System.out.println("================================================");

        scanner.close();
    }
}
