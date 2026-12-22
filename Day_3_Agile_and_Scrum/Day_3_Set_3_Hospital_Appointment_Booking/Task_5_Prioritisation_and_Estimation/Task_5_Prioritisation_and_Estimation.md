
# Day 3 - Agile and Scrum

## Set 3 - Hospital Appointment Booking Application

### Task 5 - Prioritisation and Estimation

### 1. Introduction

Prioritisation helps the team identify important features based on business value and implementation effort. Planning Poker is used to estimate the complexity of user stories.

### 2. Prioritisation Based on Business Value and Effort

The following stories are prioritised based on their importance to patients and hospital operations.

| Story ID | User Story                       | Business Value | Effort | Priority    |
| -------- | -------------------------------- | -------------- | ------ | ----------- |
| US01     | Search Doctors                   | High           | Low    | Must Have   |
| US02     | View Doctor Profiles             | Medium         | Low    | Should Have |
| US03     | View Available Appointment Slots | High           | Medium | Must Have   |
| US04     | Book an Appointment              | High           | Medium | Must Have   |
| US05     | View Existing Appointments       | High           | Low    | Must Have   |
| US06     | Reschedule an Appointment        | High           | Medium | Must Have   |
| US07     | Confirm Rescheduled Appointment  | Medium         | Low    | Should Have |
| US08     | Cancel an Appointment            | High           | Low    | Must Have   |
| US09     | Booking Confirmation             | High           | Low    | Must Have   |
| US10     | Appointment Reminders            | High           | Medium | Should Have |
| US11     | Rescheduling Notification        | Medium         | Low    | Should Have |
| US12     | Cancellation Notification        | Medium         | Low    | Should Have |
| US13     | Set Doctor Availability          | High           | Medium | Must Have   |
| US14     | Block Unavailable Time Slots     | High           | Low    | Must Have   |
| US15     | View Daily Appointment Schedule  | High           | Medium | Should Have |
| US16     | Update Appointment Availability  | Medium         | Medium | Could Have  |

### 3. Planning Poker Estimation

Planning Poker is an Agile estimation technique where team members discuss each user story and select story points based on complexity, effort, and uncertainty.

The Fibonacci scale is used:

- 1 – Very simple
- 2 – Simple
- 3 – Medium
- 5 – Complex
- 8 – Very complex
- 13 – Extremely complex

| Story ID | User Story                       | Story Points |
| -------- | -------------------------------- | ------------ |
| US01     | Search Doctors                   | 3            |
| US02     | View Doctor Profiles             | 2            |
| US03     | View Available Appointment Slots | 5            |
| US04     | Book an Appointment              | 8            |
| US05     | View Existing Appointments       | 3            |
| US06     | Reschedule an Appointment        | 5            |
| US07     | Confirm Rescheduled Appointment  | 2            |
| US08     | Cancel an Appointment            | 3            |
| US09     | Booking Confirmation             | 2            |
| US10     | Appointment Reminders            | 5            |
| US11     | Rescheduling Notification        | 2            |
| US12     | Cancellation Notification        | 2            |
| US13     | Set Doctor Availability          | 5            |
| US14     | Block Unavailable Time Slots     | 3            |
| US15     | View Daily Appointment Schedule  | 5            |
| US16     | Update Appointment Availability  | 3            |

**Total Backlog Estimation: 58 Story Points**

### 4. Outlier Discussion

During Planning Poker, the team discussed US04 – Book an Appointment.

- One developer estimated 5 points.
- Another developer estimated 8 points.
- Another developer estimated 13 points.

The team discussed slot availability checks, booking validation, and duplicate booking prevention. Finally, the team agreed on **8 story points**.

### 5. Story Points vs Hours

**Story Points:**

- Measure the relative complexity and effort of a user story.
- Consider uncertainty and difficulty.
- Do not represent a fixed amount of time.

**Hours:**

- Measure the actual time required to complete a task.
- Used for daily planning and tracking work.
- Can vary depending on the developer and task.

### 6. Conclusion

The hospital appointment booking backlog was prioritised based on business value and effort. Planning Poker was used to estimate all 16 user stories using Fibonacci values. The total estimated backlog size is 58 story points.

