Hospital Appointment Desk
Task 1 – Searching
- Linear Search: Time Complexity – O(n). It checks patient IDs one by one until the required ID is found.
- Binary Search: Time Complexity – O(log n). It repeatedly divides the sorted patient ID list into halves.
- Space Complexity: O(1) for both algorithms.
- Binary Search is more efficient for searching a large, sorted patient database.
Task 2 – Sorting
- Selection Sort: Time Complexity – O(n²). It repeatedly finds the smallest appointment based on urgency and arrival time and places it in the correct position.
- Quick Sort: Average Time Complexity – O(n log n), Worst Case – O(n²). It partitions appointments around a pivot and sorts the partitions recursively.
- Space Complexity: Selection Sort – O(1), Quick Sort – O(log n) average recursion space.
- Quick Sort is generally faster for large appointment lists, while Selection Sort is suitable for smaller datasets.
Task 3 – Duplicate Detection
- HashSet: Average Time Complexity – O(1) for insertion and duplicate checking.
- Processing all bookings takes O(n) average time.
- Space Complexity: O(n), as unique patient and appointment-slot combinations are stored.
- HashSet avoids repeated list scanning and efficiently identifies patients booked for the same time slot.
Task 4 – Stack and Queue
- Queue: Enqueue and dequeue operations take O(1) time using a circular array.
- Stack: Push, pop and peek operations take O(1) time.
- Space Complexity: O(n) for both data structures.
- Queue follows FIFO (First In, First Out) for managing walk-in patients, while Stack follows LIFO (Last In, First Out) for maintaining recently viewed patient history.
Task 5 – Greedy and Dynamic Programming
- Dynamic Programming: Time Complexity – O(n log n), including sorting and binary search for previous compatible appointments.
- Space Complexity: O(n) for the DP array and appointment selection tracking.
- Greedy Algorithm: Time Complexity – O(n log n), including sorting appointments by finishing time. Selection takes O(n).
- Space Complexity: O(n) for the sorted appointment array.
- Both approaches find the maximum number of non-overlapping appointments when every appointment has equal value.
- Greedy selects the appointment that finishes earliest, while Dynamic Programming compares including and excluding each appointment.