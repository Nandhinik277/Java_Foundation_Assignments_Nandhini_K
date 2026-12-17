# Day 1 – Set 1: Complexity Notes
## Retail Order Desk

### Task 1 – Searching
- Linear Search: Checks orders one by one.
  - Time: O(n), Space: O(1).
- Binary Search: Searches sorted orders by dividing the range in half.
  - Time: O(log n), Space: O(1).
- Binary Search performed faster on 50,000 records.

### Task 2 – Sorting
- Bubble Sort: Compares and swaps neighbouring elements.
  - Time: O(n²), Space: O(1).
- Merge Sort: Divides and merges sorted parts.
  - Time: O(n log n), Space: O(n).
- Built-in Sort: Uses Java's optimized sorting implementation.
  - Time: O(n log n) worst case.
- Compared all three using 10,000 records.

### Task 3 – Duplicate Detection
- Used HashMap with customer ID, amount and creation minute as the key.
- Identifies duplicate orders efficiently.
- Expected Time: O(n).
- Space: O(n).

### Task 4 – Stack and Queue
- Custom Stack: Implemented using an array for undo operations.
  - Follows LIFO.
  - Push/Pop: O(1).
- Custom Circular Queue: Implemented using an array for dispatch.
  - Follows FIFO.
  - Enqueue/Dequeue: O(1).
- Compared both with Java ArrayDeque.

### Task 5 – Greedy and Dynamic Programming
- Greedy: Selects the largest denomination first.
  - Time: O(A + d), including result generation.
- Dynamic Programming: Stores minimum coin counts for each amount.
  - Time: O(A × d).
  - Space: O(A).
- Demonstrated that Greedy fails for amount 6 with denominations 4, 3, 1.
- DP gives the optimal answer.

### Overall Learning
- Practised searching and sorting algorithms.
- Understood HashMap, Stack and Queue.
- Learned the difference between Greedy and Dynamic Programming.
- Compared algorithm performance and complexity.
- Completed all five Set 1 tasks using Java 21.