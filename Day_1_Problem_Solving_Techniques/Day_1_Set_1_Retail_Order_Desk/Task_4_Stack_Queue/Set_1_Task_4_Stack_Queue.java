
package Day_1_Problem_Solving_Techniques.Day_1_Set_1_Retail_Order_Desk.Task_4_Stack_Queue;

import java.util.*;

public class Set_1_Task_4_Stack_Queue {

    static class OrderEdit {
        int orderId;
        double oldAmount;
        double newAmount;

        OrderEdit(int orderId, double oldAmount, double newAmount) {
            this.orderId = orderId;
            this.oldAmount = oldAmount;
            this.newAmount = newAmount;
        }

        public String toString() {
            return "Order " + orderId + ": Rs." + newAmount +
                " -> Rs." + oldAmount;
        }
    }

    static class OrderStack {
        OrderEdit[] edits = new OrderEdit[10];
        int top = -1;

        void push(OrderEdit edit) {
            if (top == edits.length - 1) {
                System.out.println("Undo history is full.");
                return;
            }
            edits[++top] = edit;
        }

        OrderEdit pop() {
            if (top == -1) {
                return null;
            }
            OrderEdit edit = edits[top];
            edits[top--] = null;
            return edit;
        }

        boolean isEmpty() {
            return top == -1;
        }
    }

    static class DispatchQueue {
        int[] orders = new int[10];
        int front = 0;
        int rear = -1;
        int size = 0;

        void enqueue(int orderId) {
            if (size == orders.length) {
                System.out.println("Dispatch queue is full.");
                return;
            }

            rear = (rear + 1) % orders.length;
            orders[rear] = orderId;
            size++;
        }

        int dequeue() {
            if (size == 0) {
                return -1;
            }

            int orderId = orders[front];
            front = (front + 1) % orders.length;
            size--;

            return orderId;
        }

        boolean isEmpty() {
            return size == 0;
        }
    }

    public static void main(String[] args) {

        System.out.println("--- CUSTOM STACK: UNDO ORDER EDITS ---");

        OrderStack history = new OrderStack();

        history.push(new OrderEdit(1001, 500, 700));
        history.push(new OrderEdit(1002, 800, 900));
        history.push(new OrderEdit(1003, 400, 600));

        while (!history.isEmpty()) {
            System.out.println("Undo: " + history.pop());
        }

        System.out.println("\n--- ARRAYDEQUE STACK: UNDO ORDER EDITS ---");

        ArrayDeque<OrderEdit> editHistory = new ArrayDeque<>();

        editHistory.push(new OrderEdit(1001, 500, 700));
        editHistory.push(new OrderEdit(1002, 800, 900));
        editHistory.push(new OrderEdit(1003, 400, 600));

        while (!editHistory.isEmpty()) {
            System.out.println("Undo: " + editHistory.pop());
        }

        System.out.println("\n--- CUSTOM QUEUE: ORDER DISPATCH ---");

        DispatchQueue dispatch = new DispatchQueue();

        dispatch.enqueue(1001);
        dispatch.enqueue(1002);
        dispatch.enqueue(1003);

        while (!dispatch.isEmpty()) {
            System.out.println("Dispatching Order: " + dispatch.dequeue());
        }

        System.out.println("\n--- ARRAYDEQUE QUEUE: ORDER DISPATCH ---");

        ArrayDeque<Integer> dispatchLine = new ArrayDeque<>();

        dispatchLine.offer(1001);
        dispatchLine.offer(1002);
        dispatchLine.offer(1003);

        while (!dispatchLine.isEmpty()) {
            System.out.println("Dispatching Order: " + dispatchLine.poll());
        }

        System.out.println("\nAll Stack and Queue operations completed.");
    }
}
