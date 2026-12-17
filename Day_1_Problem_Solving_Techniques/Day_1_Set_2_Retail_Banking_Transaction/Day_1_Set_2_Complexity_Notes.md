# Day 1 – Set 2: Complexity Notes

## Task 1 – Searching

- **Binary Search**
  - Best Case: O(1) – Target is found at the middle.
  - Average Case: O(log n) – Search space is reduced by half in each step.
  - Worst Case: O(log n) – Maximum number of comparisons when searching a sorted array.
  - Space Complexity: O(1).

- **Linear Search**
  - Best Case: O(1) – Target is found at the first position.
  - Average Case: O(n) – May check approximately half the elements.
  - Worst Case: O(n) – Target is at the last position or not present.
  - Space Complexity: O(1).

- **Observation:** Binary Search is more efficient for large sorted transaction ID lists.

## Task 2 – Sorting

- **Insertion Sort**
  - Best Case: O(n) – Transactions are already sorted.
  - Average Case: O(n²) – Elements may need to be shifted.
  - Worst Case: O(n²) – Transactions are in reverse order.
  - Space Complexity: O(1).
  - Stable: Yes. Transactions with the same timestamp maintain their original order.

- **Merge Sort**
  - Best Case: O(n log n).
  - Average Case: O(n log n).
  - Worst Case: O(n log n).
  - Space Complexity: O(n) – Temporary arrays are used during merging.
  - Stable: Yes. Equal timestamps maintain their original order.

- **Observation:** Merge Sort performs better for large datasets, while Insertion Sort is suitable for small or nearly sorted datasets.

## Task 3 – Duplicate Detection

- **HashMap-Based Duplicate Detection**
  - Average Time Complexity: O(n) – HashMap lookup and insertion take O(1) average time per transaction.
  - Worst Case: O(n²) – Multiple transactions with the same account, amount, and merchant may require repeated timestamp comparisons.
  - Space Complexity: O(n) – Stores transaction keys and matching transaction records.
  - Duplicate Condition: Same account number, amount, and merchant within 60 seconds.

- **Observation:** HashMap helps group matching transactions and reduces unnecessary comparisons.

## Task 4 – Stack and Queue

- **Manual Review Queue**
  - Enqueue: O(1) – Adds a transaction to the rear.
  - Dequeue: O(1) – Removes a transaction from the front.
  - Space Complexity: O(n).
  - Follows FIFO (First In, First Out).

- **Adjustment Stack**
  - Push: O(1) – Adds an adjustment to the top.
  - Pop: O(1) – Removes the latest adjustment.
  - Peek: O(1) – Views the latest adjustment.
  - Space Complexity: O(n).
  - Follows LIFO (Last In, First Out).

- **Observation:** A queue is suitable for processing manual reviews in arrival order, while a stack supports reversing the latest adjustment.

## Task 5 – Divide and Conquer

- **Brute-Force Approach**
  - Best Case: O(n) – Every transaction amount must be checked.
  - Average Case: O(n) – Scans all transaction amounts.
  - Worst Case: O(n) – Scans all transaction amounts.
  - Space Complexity: O(1).

- **Divide and Conquer Approach**
  - Best Case: O(n) – Each amount is processed through recursive division and combination.
  - Average Case: O(n) – Processes all elements while combining minimum and maximum values.
  - Worst Case: O(n) – Every element is included in the recursive process.
  - Auxiliary Space Complexity: O(log n) – Recursive call stack for balanced division.

- **Observation:** Divide and Conquer reduces the number of comparisons when finding both minimum and maximum values compared with the brute-force approach.

## Overall Conclusion

- Binary Search is efficient for searching sorted transaction IDs.
- Merge Sort is suitable for sorting large transaction statements and is stable.
- HashMap helps identify possible duplicate transactions efficiently.
- Stack and Queue handle adjustment reversal and manual review processing.
- Divide and Conquer finds minimum and maximum transaction amounts with fewer comparisons.
- Choosing the correct data structure and algorithm improves performance when processing large banking transaction records.