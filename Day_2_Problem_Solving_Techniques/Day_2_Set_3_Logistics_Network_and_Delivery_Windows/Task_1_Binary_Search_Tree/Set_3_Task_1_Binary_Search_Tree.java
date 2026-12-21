
import java.util.*;

class HubNode {
    String hubCode;
    HubNode left;
    HubNode right;

    HubNode(String hubCode) {
        this.hubCode = hubCode;
        left = null;
        right = null;
    }
}

class HubBST {
    HubNode root;

    HubNode insert(HubNode root, String hubCode) {
        if (root == null) {
            return new HubNode(hubCode);
        }

        int comparison = hubCode.compareToIgnoreCase(root.hubCode);

        if (comparison < 0) {
            root.left = insert(root.left, hubCode);
        } else if (comparison > 0) {
            root.right = insert(root.right, hubCode);
        }

        return root;
    }

    boolean search(HubNode root, String hubCode) {
        if (root == null) {
            return false;
        }

        int comparison = hubCode.compareToIgnoreCase(root.hubCode);

        if (comparison == 0) {
            return true;
        }

        if (comparison < 0) {
            return search(root.left, hubCode);
        }

        return search(root.right, hubCode);
    }

    void inorder(HubNode root) {
        if (root != null) {
            inorder(root.left);
            System.out.print(root.hubCode + " ");
            inorder(root.right);
        }
    }

    void preorder(HubNode root) {
        if (root != null) {
            System.out.print(root.hubCode + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    void postorder(HubNode root) {
        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.hubCode + " ");
        }
    }

    int height(HubNode root) {
        if (root == null) {
            return -1;
        }

        int leftHeight = height(root.left);
        int rightHeight = height(root.right);

        return 1 + Math.max(leftHeight, rightHeight);
    }
}

public class Set_3_Task_1_Binary_Search_Tree {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        HubBST bst = new HubBST();

        String[] hubCodes = {
            "H50", "H30", "H70", "H20", "H40",
            "H60", "H80", "H10", "H35", "H65"
        };

        System.out.println("================================================");
        System.out.println(" LOGISTICS HUB MANAGEMENT SYSTEM");
        System.out.println("================================================");

        System.out.println("\nINSERTING HUB CODES");
        System.out.println("--------------------------------");

        for (String code : hubCodes) {
            bst.root = bst.insert(bst.root, code);
            System.out.println("Inserted: " + code);
        }

        System.out.println("\nTotal Hubs Inserted: " + hubCodes.length);

        System.out.println("\nINORDER TRAVERSAL");
        System.out.println("--------------------------------");
        bst.inorder(bst.root);

        System.out.println("\n\nPREORDER TRAVERSAL");
        System.out.println("--------------------------------");
        bst.preorder(bst.root);

        System.out.println("\n\nPOSTORDER TRAVERSAL");
        System.out.println("--------------------------------");
        bst.postorder(bst.root);

        System.out.println("\n\nBST HEIGHT ANALYSIS");
        System.out.println("--------------------------------");
        System.out.println("Height of BST: " + bst.height(bst.root) + " edges");

        System.out.println("\nHUB SEARCH");
        System.out.println("--------------------------------");
        System.out.print("Enter Hub Code to Search: ");
        String searchCode = sc.nextLine().trim().toUpperCase();

        if (bst.search(bst.root, searchCode)) {
            System.out.println(searchCode + " found in the BST.");
        } else {
            System.out.println(searchCode + " not found in the BST.");
        }

        System.out.println("\nSORTED INPUT DEMONSTRATION");
        System.out.println("--------------------------------");

        HubBST sortedBST = new HubBST();

        String[] sortedCodes = {
            "H10", "H20", "H30", "H40",
            "H50", "H60", "H70", "H80"
        };

        System.out.println("Inserting hub codes in sorted order:");

        for (String code : sortedCodes) {
            sortedBST.root = sortedBST.insert(sortedBST.root, code);
            System.out.print(code + " ");
        }

        System.out.println("\nHeight of Sorted BST: "
                + sortedBST.height(sortedBST.root) + " edges");

        System.out.println("\nSorted BST Inorder Traversal:");
        sortedBST.inorder(sortedBST.root);

        System.out.println("\n\nSORTED INPUT ANALYSIS");
        System.out.println("--------------------------------");
        System.out.println("Sorted insertion creates a right-skewed BST.");
        System.out.println("The tree becomes unbalanced.");
        System.out.println("Search and insertion can degrade to O(n).");

        System.out.println("\n================================================");
        System.out.println(" HUB MANAGEMENT OPERATIONS COMPLETED");
        System.out.println("================================================");

        sc.close();
    }
}
