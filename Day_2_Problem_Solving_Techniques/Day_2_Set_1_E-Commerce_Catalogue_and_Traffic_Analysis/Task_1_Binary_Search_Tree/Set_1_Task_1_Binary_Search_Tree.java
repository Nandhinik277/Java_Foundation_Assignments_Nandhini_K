
import java.util.Scanner;

class Node {
    String category;
    Node left;
    Node right;

    Node(String category) {
        this.category = category;
        left = null;
        right = null;
    }
}

class BinarySearchTree {

    Node root;

    Node insert(Node root, String category) {

        if (root == null) {
            return new Node(category);
        }

        int comparison = category.compareToIgnoreCase(root.category);

        if (comparison < 0) {
            root.left = insert(root.left, category);
        } else if (comparison > 0) {
            root.right = insert(root.right, category);
        }

        return root;
    }

    boolean search(Node root, String category) {

        if (root == null) {
            return false;
        }

        int comparison = category.compareToIgnoreCase(root.category);

        if (comparison == 0) {
            return true;
        } else if (comparison < 0) {
            return search(root.left, category);
        } else {
            return search(root.right, category);
        }
    }

    void inorder(Node root) {

        if (root != null) {
            inorder(root.left);
            System.out.print(root.category + " | ");
            inorder(root.right);
        }
    }

    void preorder(Node root) {

        if (root != null) {
            System.out.print(root.category + " | ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    void postorder(Node root) {

        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.category + " | ");
        }
    }
}


public class Set_1_Task_1_Binary_Search_Tree {

    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);

        BinarySearchTree bst = new BinarySearchTree();

        String[] categories = {
            "Electronics",
            "Fashion",
            "Books",
            "Furniture",
            "Grocery",
            "Mobiles",
            "Laptops",
            "Shoes",
            "Watches",
            "Toys",
            "Beauty",
            "Sports",
            "Kitchen",
            "Accessories",
            "Home Decor"
        };

        System.out.println("================================================");
        System.out.println(" E-COMMERCE PRODUCT CATEGORY MANAGEMENT SYSTEM");
        System.out.println("================================================");

        System.out.println("\nINSERTING PRODUCT CATEGORIES");
        System.out.println("--------------------------------");

        for (String category : categories) {
            bst.root = bst.insert(bst.root, category);
            System.out.println("Inserted: " + category);
        }

        System.out.println("\nTotal Categories Inserted: " + categories.length);

        System.out.println("\nINORDER TRAVERSAL");
        System.out.println("--------------------------------");
        bst.inorder(bst.root);

        System.out.println("\n\nPREORDER TRAVERSAL");
        System.out.println("--------------------------------");
        bst.preorder(bst.root);

        System.out.println("\n\nPOSTORDER TRAVERSAL");
        System.out.println("--------------------------------");
        bst.postorder(bst.root);

        System.out.println("\n\nCATEGORY SEARCH");
        System.out.println("--------------------------------");

        System.out.print("Enter category to search: ");
        String searchCategory = scanner.nextLine().trim();

        if (searchCategory.isEmpty()) {
            System.out.println("Category name cannot be empty.");
        } else if (bst.search(bst.root, searchCategory)) {
            System.out.println(searchCategory + " found in the BST.");
        } else {
            System.out.println(searchCategory + " not found in the BST.");
        }

        System.out.println("\n================================================");
        System.out.println(" BST OPERATIONS COMPLETED SUCCESSFULLY");
        System.out.println("================================================");

        scanner.close();
    }
}
