
# Day 4 – Doing Scrum – Sprint Simulation

## Set 1 – Digital Wallet Application

## Task 5 – Sprint Burndown Chart and Trend Interpretation

### 1. Introduction

A Sprint Burndown Chart is an Agile tracking tool used to monitor the remaining work during a sprint.

It compares the ideal remaining work with the actual remaining work throughout the sprint.

For this Digital Wallet Application, the sprint duration is 10 working days and the initial sprint backlog contains 21 story points.

The chart is prepared using the illustrative completed-points dataset maintained in `completed_points.csv` and `burndown_data.csv`.

### 2. Sprint Information

- Sprint Duration: 10 working days
- Initial Sprint Backlog: 21 story points
- Average Historical Velocity: 22.67 story points
- Total Completed Story Points: 21
- Remaining Story Points at Sprint End: 0

### 3. Ideal Burndown Calculation

The ideal burndown assumes that work is completed at a consistent rate throughout the sprint.

Ideal Daily Burn Rate = Initial Story Points / Sprint Duration

Ideal Daily Burn Rate = 21 / 10

**Ideal Daily Burn Rate = 2.1 story points per day**

Ideal Remaining Work = Initial Story Points - (Daily Burn Rate × Sprint Day)

For example:

Day 4 Ideal Remaining Work = 21 - (2.1 × 4)

Day 4 Ideal Remaining Work = 12.6 story points.

### 4. Actual Burndown Data

The following table represents the actual sprint progress.

| Day | Completed Points | Actual Remaining Points | Ideal Remaining Points |
| --- | ---------------- | ----------------------- | ---------------------- |
| 0   | 0                | 21                      | 21.0                   |
| 1   | 2                | 19                      | 18.9                   |
| 2   | 3                | 16                      | 16.8                   |
| 3   | 2                | 14                      | 14.7                   |
| 4   | 0                | 14                      | 12.6                   |
| 5   | 3                | 11                      | 10.5                   |
| 6   | 2                | 9                       | 8.4                    |
| 7   | 3                | 6                       | 6.3                    |
| 8   | 2                | 4                       | 4.2                    |
| 9   | 2                | 2                       | 2.1                    |
| 10  | 2                | 0                       | 0.0                    |

Total Completed Points = 2 + 3 + 2 + 0 + 3 + 2 + 3 + 2 + 2 + 2

**Total = 21 story points**

### 5. Burndown Chart

The Sprint Burndown Chart is provided in the file:

`sprint_burndown.png`

The chart contains:

- X-axis: Sprint Days (0–10).
- Y-axis: Remaining Story Points (0–21).
- Ideal Remaining Work: A straight declining reference line.
- Actual Remaining Work: The actual daily remaining work based on completed story points.

### 6. Trend Interpretation

**Day 0–3: Initial Progress**

The team completes 7 story points during the first three days. Actual remaining work decreases from 21 to 14 points.

The team makes steady progress and remains slightly ahead of the ideal trend.

**Day 4: Progress Stagnation**

No story points are completed on Day 4. Actual remaining work stays at 14 points, while the ideal remaining work decreases to 12.6 points.

This indicates a temporary delay in completing sprint work.

**Day 5–7: Improved Progress**

The team completes 8 story points over these three days. Actual remaining work decreases from 14 to 6 points.

The team improves its progress and moves slightly ahead of the ideal trend.

**Day 8–10: Sprint Completion**

The team completes the remaining 6 story points over the final three days.

The actual remaining work reaches zero on Day 10, indicating that all 21 planned story points have been completed.

### 7. Key Observations

1. The team completed all 21 planned story points.
2. Progress temporarily stopped on Day 4.
3. The team recovered its progress during the following days.
4. The actual burndown reached zero by the end of the sprint.
5. The team achieved the planned sprint workload within the 10-day duration.

### 8. Conclusion

The Sprint Burndown Chart provides a clear visual representation of the team's progress.

Although the team experienced a temporary delay on Day 4, it recovered and completed all 21 planned story points by Day 10.

The chart demonstrates the importance of continuous progress monitoring, identifying delays early and collaborating to complete sprint commitments.

**Note:** The dataset is illustrative because the trainer's original completed-points table was not provided in the assignment brief. The CSV files and chart should use the same values.
