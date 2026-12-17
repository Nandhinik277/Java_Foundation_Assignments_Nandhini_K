# Day 1 – Set 2: Retail Banking Transaction Review

## Business Scenario

A retail bank's operations team reviews the day's card transactions. Auditors need to quickly search transaction IDs, arrange customer statements by posting date, identify duplicate transaction postings, manage transactions waiting for manual review, reverse the latest adjustments, and find the highest and lowest transaction amounts.

## Tasks

### Task 1 – Searching
- Search a sorted list of 100,000 transaction IDs using Binary Search.
- Count comparisons for best, average, and worst cases.
- Compare Binary Search performance with Linear Search.

### Task 2 – Sorting
- Sort customer transactions by posting date using Insertion Sort and Merge Sort.
- Explain sorting stability.
- Demonstrate why stability matters when transactions share the same timestamp.

### Task 3 – Duplicate Detection
- Identify duplicate transaction postings.
- Consider transactions with the same account number, amount, and merchant within 60 seconds.
- Use HashMap to group and identify potential duplicate transactions.

### Task 4 – Stack and Queue
- Implement a Queue to manage the manual-review backlog using FIFO.
- Implement a Stack to reverse the most recent transaction adjustment using LIFO.
- Implement both data structures without using Java library collections.

### Task 5 – Divide and Conquer
- Find the highest and lowest transaction amounts using Divide and Conquer.
- Compare the results and number of comparisons with a Brute-Force approach.

## Learning Objectives

- Understand searching and sorting algorithms.
- Compare algorithm performance using time and space complexity.
- Understand stable sorting and its importance.
- Apply HashMap for efficient duplicate detection.
- Implement Stack and Queue using arrays.
- Understand Divide and Conquer techniques.
- Choose suitable data structures and algorithms for real-world banking scenarios.
