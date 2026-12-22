
# Day 3 - Agile and Scrum

## Set 2 - Insurance Claims Portal

### Task 5 - Planning Poker Estimation

### 1. Introduction

Planning Poker is an Agile estimation technique used by the development team to estimate the relative effort, complexity and uncertainty involved in completing user stories.

The team uses Fibonacci story point values such as 1, 2, 3, 5, 8 and 13. Each team member independently selects a point value for a story. The team discusses different estimates and agrees on a final value.

For this task, all 15 user stories in the refined backlog are estimated.

### 2. Fibonacci Story Point Scale

| Story Points | Meaning                                    |
| ------------ | ------------------------------------------ |
| 1            | Very simple task with minimal effort       |
| 2            | Simple task with low complexity            |
| 3            | Small task with moderate effort            |
| 5            | Medium task with some complexity           |
| 8            | Complex task requiring considerable effort |
| 13           | Very complex task with high uncertainty    |

Story points represent relative effort and complexity. They do not represent the number of hours or days required.

### 3. Planning Poker Estimation

The development team discusses each user story and assigns story points based on its complexity, effort and uncertainty.

| Story ID | User Story                                | Story Points |
| -------- | ----------------------------------------- | ------------ |
| US01A    | Enter Basic Claim Information             | 3            |
| US01B    | Submit Claim and Receive Reference Number | 3            |
| US02     | Enter Policy Details                      | 3            |
| US03     | Provide Incident Details                  | 3            |
| US04A    | Upload Required Document                  | 5            |
| US04B    | View Document Upload Confirmation         | 2            |
| US05     | View Uploaded Documents                   | 3            |
| US06     | Replace Incorrect Documents               | 5            |
| US07A    | View Current Claim Status                 | 2            |
| US07B    | View Claim Progress Details               | 3            |
| US08     | View Claim History                        | 5            |
| US09     | View Claim Remarks                        | 3            |
| US10     | Receive Claim Approval Notification       | 2            |
| US11     | Receive Claim Rejection Notification      | 2            |
| US12     | Receive Settlement Payment Notification   | 3            |

### 4. Planning Poker Discussion and Outlier

During estimation, the team discussed the user story US04A - Upload Required Document.

Different team members provided different estimates:

- Developer 1 estimated 3 story points because uploading a document appeared to be a simple operation.
- Developer 2 estimated 5 story points because file type and size validation were required.
- Developer 3 estimated 8 story points because secure file handling and storage could introduce additional complexity.

The team discussed the differences and considered the validation, security and storage requirements.

After discussion, the team agreed on **5 story points** for US04A.

This discussion helped the team understand the requirements and reach a common estimation.

### 5. Total Backlog Size Calculation

The total backlog size is calculated by adding the story points of all 15 refined user stories.

| Story ID  | Story Points |
| --------- | ------------ |
| US01A     | 3            |
| US01B     | 3            |
| US02      | 3            |
| US03      | 3            |
| US04A     | 5            |
| US04B     | 2            |
| US05      | 3            |
| US06      | 5            |
| US07A     | 2            |
| US07B     | 3            |
| US08      | 5            |
| US09      | 3            |
| US10      | 2            |
| US11      | 2            |
| US12      | 3            |
| **Total** | **47**       |

**Total Backlog Size = 47 Story Points**

### 6. Importance of Planning Poker

- Encourages collaboration among team members.
- Helps identify complex and uncertain requirements.
- Allows team members to share different perspectives.
- Reduces individual estimation bias.
- Improves understanding of user stories.
- Helps the team plan sprint work more effectively.

### 7. Conclusion

Planning Poker was used to estimate all 15 refined user stories in the Insurance Claims Portal project. The team used Fibonacci story points to represent relative complexity and effort.

The team discussed an estimation difference for the document upload story and agreed on a final estimate of 5 story points.

The total estimated backlog size is **47 story points**. This estimation will help the team plan and select user stories for future sprints.
