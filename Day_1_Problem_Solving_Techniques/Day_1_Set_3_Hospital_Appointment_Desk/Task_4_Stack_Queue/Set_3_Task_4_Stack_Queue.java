
package Day_1_Problem_Solving_Techniques.Day_1_Set_3_Hospital_Appointment_Desk.Task_4_Stack_Queue;

public class Set_3_Task_4_Stack_Queue {

    static class PatientQueue {

        private int[] patients;
        private int front;
        private int rear;
        private int size;
        private int capacity;

        PatientQueue(int capacity) {
            this.capacity = capacity;
            patients = new int[capacity];
            front = 0;
            rear = -1;
            size = 0;
        }

        public void enqueue(int patientId) {

            if (size == capacity) {
                System.out.println("Queue is full. Cannot add patient " + patientId);
                return;
            }

            rear = (rear + 1) % capacity;
            patients[rear] = patientId;
            size++;

            System.out.println("Patient " + patientId + " joined the queue.");
        }

        public int dequeue() {

            if (size == 0) {
                System.out.println("Queue is empty.");
                return -1;
            }

            int patientId = patients[front];

            front = (front + 1) % capacity;
            size--;

            if (size == 0) {
                front = 0;
                rear = -1;
            }

            return patientId;
        }
        public void displayQueue() {

            if (size == 0) {
                System.out.println("No patients are waiting.");
                return;
            }

            System.out.print("Waiting Patients: ");

            for (int i = 0; i < size; i++) {

                int index = (front + i) % capacity;

                System.out.print(patients[index] + " ");
            }

            System.out.println();
        }
    }

    static class PatientStack {

        private int[] patients;
        private int top;
        private int capacity;

        PatientStack(int capacity) {
            this.capacity = capacity;
            patients = new int[capacity];
            top = -1;
        }

        public void push(int patientId) {

            if (top == capacity - 1) {
                System.out.println("History is full. Cannot add patient " + patientId);
                return;
            }

            patients[++top] = patientId;

            System.out.println("Viewed patient " + patientId + " added to history.");
        }

        public int pop() {

            if (top == -1) {
                System.out.println("Patient history is empty.");
                return -1;
            }

            return patients[top--];
        }

        public void displayHistory() {

            if (top == -1) {
                System.out.println("No recently viewed patients.");
                return;
            }

            System.out.print("Recent Patient History: ");

            for (int i = top; i >= 0; i--) {
                System.out.print(patients[i] + " ");
            }

            System.out.println();
        }

        public int peek() {

            if (top == -1) {
                System.out.println("Patient history is empty.");
                return -1;
            }

            return patients[top];
        }
    }

    public static void main(String[] args) {

        System.out.println("==============================================");
        System.out.println("       HOSPITAL PATIENT MANAGEMENT");
        System.out.println("==============================================");

        System.out.println("\n------------- WALK-IN TOKEN QUEUE ------------");

        PatientQueue queue = new PatientQueue(5);

        queue.enqueue(1001);
        queue.enqueue(1002);
        queue.enqueue(1003);
        queue.enqueue(1004);
        queue.enqueue(1005);

        System.out.println("\nPatients waiting for consultation:");
        queue.displayQueue();

        System.out.println("\nServing patients:");

        System.out.println("Serving Patient: " + queue.dequeue());
        System.out.println("Serving Patient: " + queue.dequeue());

        System.out.println("\nQueue after serving patients:");
        queue.displayQueue();

        System.out.println("\nAdding new walk-in patients:");

        queue.enqueue(1006);
        queue.enqueue(1007);

        queue.displayQueue();

        System.out.println("\n------------- RECENT PATIENT HISTORY --------");

        PatientStack stack = new PatientStack(5);

        stack.push(2001);
        stack.push(2002);
        stack.push(2003);
        stack.push(2004);

        System.out.println("\nRecently viewed patients:");
        stack.displayHistory();

        System.out.println("\nMost recently viewed patient: " + stack.peek());

        System.out.println("\nRemoving the latest viewed patient:");
        System.out.println("Removed Patient: " + stack.pop());

        System.out.println("\nPatient history after removal:");
        stack.displayHistory();

        System.out.println("\n==============================================");
    }
}
