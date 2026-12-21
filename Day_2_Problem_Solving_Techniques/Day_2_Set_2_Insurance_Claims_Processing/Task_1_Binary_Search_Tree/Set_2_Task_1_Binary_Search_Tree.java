
import java.util.Scanner;

class ClaimNode {

    int claimId;
    ClaimNode left;
    ClaimNode right;

    ClaimNode(int claimId) {
        this.claimId = claimId;
        left = null;
        right = null;
    }
}

class ClaimBST {

    ClaimNode root;

    boolean insert(int claimId) {

        if (root == null) {
            root = new ClaimNode(claimId);
            return true;
        }

        ClaimNode current = root;

        while (true) {

            if (claimId < current.claimId) {

                if (current.left == null) {
                    current.left = new ClaimNode(claimId);
                    return true;
                }

                current = current.left;

            } else if (claimId > current.claimId) {

                if (current.right == null) {
                    current.right = new ClaimNode(claimId);
                    return true;
                }

                current = current.right;

            } else {

                return false;
            }
        }
    }

    boolean search(int claimId) {

        ClaimNode current = root;

        while (current != null) {

            if (claimId == current.claimId) {
                return true;
            }

            if (claimId < current.claimId) {
                current = current.left;
            } else {
                current = current.right;
            }
        }

        return false;
    }

    void inorder(ClaimNode node) {

        if (node != null) {

            inorder(node.left);
            System.out.print(node.claimId + " ");
            inorder(node.right);
        }
    }

    void preorder(ClaimNode node) {

        if (node != null) {

            System.out.print(node.claimId + " ");
            preorder(node.left);
            preorder(node.right);
        }
    }

    void postorder(ClaimNode node) {

        if (node != null) {

            postorder(node.left);
            postorder(node.right);
            System.out.print(node.claimId + " ");
        }
    }

    boolean isEmpty() {
        return root == null;
    }
}

public class Set_2_Task_1_Binary_Search_Tree {

    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);

        ClaimBST bst = new ClaimBST();

        System.out.println("================================================");
        System.out.println(" INSURANCE CLAIM MANAGEMENT SYSTEM");
        System.out.println("================================================");

        System.out.print("\nEnter number of claims: ");

        int count = scanner.nextInt();

        if (count < 0) {
            System.out.println("Invalid number of claims.");
            scanner.close();
            return;
        }

        System.out.println("\nINSERTING CLAIM IDs");
        System.out.println("--------------------------------");

        int insertedCount = 0;
        int duplicateCount = 0;

        for (int i = 0; i < count; i++) {

            System.out.print("Enter Claim ID " + (i + 1) + ": ");

            int claimId = scanner.nextInt();

            if (bst.insert(claimId)) {

                insertedCount++;

                System.out.println(
                    "Claim ID " + claimId + " inserted successfully."
                );

            } else {

                duplicateCount++;

                System.out.println(
                    "Duplicate Claim ID " + claimId + " rejected."
                );
            }
        }

        System.out.println("\nCLAIM INSERTION SUMMARY");
        System.out.println("--------------------------------");

        System.out.println("Total Claims Entered: " + count);
        System.out.println("Successfully Inserted: " + insertedCount);
        System.out.println("Duplicate Claims Rejected: " + duplicateCount);

        System.out.println("\nINORDER TRAVERSAL");
        System.out.println("--------------------------------");

        if (bst.isEmpty()) {
            System.out.println("BST is empty. No claims to display.");
        } else {
            bst.inorder(bst.root);
            System.out.println();
        }

        System.out.println("\nPREORDER TRAVERSAL");
        System.out.println("--------------------------------");

        if (bst.isEmpty()) {
            System.out.println("BST is empty. No claims to display.");
        } else {
            bst.preorder(bst.root);
            System.out.println();
        }

        System.out.println("\nPOSTORDER TRAVERSAL");
        System.out.println("--------------------------------");

        if (bst.isEmpty()) {
            System.out.println("BST is empty. No claims to display.");
        } else {
            bst.postorder(bst.root);
            System.out.println();
        }

        System.out.println("\nCLAIM SEARCH");
        System.out.println("--------------------------------");

        System.out.print("Enter Claim ID to search: ");

        int searchId = scanner.nextInt();

        if (bst.search(searchId)) {

            System.out.println(
                "Claim ID " + searchId + " found in the BST."
            );

        } else {

            System.out.println(
                "Claim ID " + searchId + " not found in the BST."
            );
        }

        System.out.println("\nTRAVERSAL ANALYSIS");
        System.out.println("--------------------------------");

        System.out.println(
            "Inorder traversal produces claim IDs in ascending order."
        );

        System.out.println(
            "Preorder traversal visits the root before its children."
        );

        System.out.println(
            "Postorder traversal visits children before the root."
        );

        System.out.println("\n================================================");
        System.out.println(" CLAIM MANAGEMENT OPERATIONS COMPLETED");
        System.out.println("================================================");

        scanner.close();
    }
}
