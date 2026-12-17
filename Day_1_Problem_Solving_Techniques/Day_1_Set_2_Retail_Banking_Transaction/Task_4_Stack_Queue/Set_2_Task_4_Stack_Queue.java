
package Day_1_Problem_Solving_Techniques.Day_1_Set_2_Retail_Banking_Transaction.Task_4_Stack_Queue;

class ManualReviewQueue {
    private final String[] transactions;
    private int front;
    private int rear;
    private int size;

    ManualReviewQueue(int capacity) {
        transactions = new String[capacity];
        front = 0;
        rear = -1;
        size = 0;
    }

    void enqueue(String transactionId) {
        if (size == transactions.length) {
            System.out.println("Queue is full. Cannot add " + transactionId);
            return;
        }

        rear = (rear + 1) % transactions.length;
        transactions[rear] = transactionId;
        size++;

        System.out.println("Added to review queue: " + transactionId);
    }

    String dequeue() {
        if (size == 0) {
            System.out.println("Queue is empty.");
            return null;
        }

        String transactionId = transactions[front];
        transactions[front] = null;
        front = (front + 1) % transactions.length;
        size--;

        return transactionId;
    }

    void display() {
        if (size == 0) {
            System.out.println("Review queue is empty.");
            return;
        }

        System.out.print("Review queue (front to rear): ");

        for (int i = 0; i < size; i++) {
            int index = (front + i) % transactions.length;
            System.out.print(transactions[index] + " ");
        }

        System.out.println();
    }
}

class Adjustment {
    String transactionId;
    long previousAmountPaise;
    long updatedAmountPaise;

    Adjustment(String transactionId, long previousAmountPaise,
            long updatedAmountPaise) {
        this.transactionId = transactionId;
        this.previousAmountPaise = previousAmountPaise;
        this.updatedAmountPaise = updatedAmountPaise;
    }
}

class AdjustmentStack {
    private final Adjustment[] adjustments;
    private int top;

    AdjustmentStack(int capacity) {
        adjustments = new Adjustment[capacity];
        top = -1;
    }

    void push(Adjustment adjustment) {
        if (top == adjustments.length - 1) {
            System.out.println("Adjustment stack is full.");
            return;
        }

        adjustments[++top] = adjustment;
        System.out.println("Adjustment saved: " + adjustment.transactionId);
    }

    Adjustment pop() {
        if (top == -1) {
            System.out.println("No adjustment available to reverse.");
            return null;
        }

        Adjustment adjustment = adjustments[top];
        adjustments[top] = null;
        top--;

        return adjustment;
    }

    Adjustment peek() {
        if (top == -1) {
            return null;
        }

        return adjustments[top];
    }
}

public class Set_2_Task_4_Stack_Queue {

    public static void main(String[] args) {

        System.out.println("==============================================");
        System.out.println(" RETAIL BANKING TRANSACTION REVIEW");
        System.out.println(" TASK 4 - STACK AND QUEUE");
        System.out.println("==============================================");

        System.out.println("\n--- MANUAL REVIEW QUEUE (FIFO) ---");

        ManualReviewQueue reviewQueue = new ManualReviewQueue(5);

        reviewQueue.enqueue("TXN6001");
        reviewQueue.enqueue("TXN6002");
        reviewQueue.enqueue("TXN6003");

        reviewQueue.display();

        String reviewed = reviewQueue.dequeue();
        System.out.println("Transaction sent for review: " + reviewed);

        reviewQueue.display();

        System.out.println("\n--- ADJUSTMENT STACK (LIFO) ---");

        AdjustmentStack adjustmentStack = new AdjustmentStack(5);

        adjustmentStack.push(new Adjustment("TXN7001", 250000, 230000));
        adjustmentStack.push(new Adjustment("TXN7002", 180000, 200000));

        Adjustment latest = adjustmentStack.peek();

        if (latest != null) {
            System.out.println("Most recent adjustment: " + latest.transactionId);
        }

        Adjustment undo = adjustmentStack.pop();

        if (undo != null) {
            System.out.println("Reversing adjustment for: " + undo.transactionId);
            System.out.printf("Updated amount to restore: Rs. %.2f%n",
                    undo.previousAmountPaise / 100.0);
            System.out.printf("Amount before reversal: Rs. %.2f%n",
                    undo.updatedAmountPaise / 100.0);
            System.out.println("Adjustment successfully reversed.");
        }

        System.out.println("\n==============================================");
        System.out.println(" TASK 4 EXECUTION COMPLETED");
        System.out.println("==============================================");
    }
}
