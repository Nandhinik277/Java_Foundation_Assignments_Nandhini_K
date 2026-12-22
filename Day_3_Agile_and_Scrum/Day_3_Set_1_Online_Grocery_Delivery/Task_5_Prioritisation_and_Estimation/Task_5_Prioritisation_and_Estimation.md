

# Day 3 - Agile and Scrum

## Set 1 - Online Grocery Delivery Application

### Task 5 - Prioritisation and Estimation

### 1. Introduction

Prioritisation and estimation help the Scrum team decide which user stories should be developed first and understand the relative effort required to complete them.

MoSCoW is used to prioritise the product backlog, while Fibonacci story points are used to estimate the complexity and effort of each user story.

### 2. MoSCoW Prioritisation

MoSCoW is an Agile prioritisation technique that classifies requirements into four categories.

- **Must Have:** Essential features required for the application to function.
- **Should Have:** Important features that provide significant value.
- **Could Have:** Optional features that improve the user experience.
- **Won't Have:** Features excluded from the current release.

### 3. Backlog Prioritisation and Story Point Estimation

The following table shows the priority and estimated story points for all 12 user stories.

| Story ID | User Story                     | Epic              | MoSCoW Priority | Story Points |
| -------- | ------------------------------ | ----------------- | --------------- | ------------ |
| US01     | Browse Grocery Categories      | Browse and Search | Must Have       | 3            |
| US02     | Search Products                | Browse and Search | Must Have       | 5            |
| US03     | Filter Products by Price       | Browse and Search | Could Have      | 3            |
| US04     | View Product Details           | Browse and Search | Should Have     | 3            |
| US05     | Add Products to Cart           | Cart and Checkout | Must Have       | 5            |
| US06     | Update Cart Quantity           | Cart and Checkout | Must Have       | 3            |
| US07     | Select Delivery Address        | Cart and Checkout | Must Have       | 5            |
| US08     | Make Online Payment            | Cart and Checkout | Must Have       | 8            |
| US09     | View Order Status              | Delivery Tracking | Should Have     | 3            |
| US10     | Track Delivery                 | Delivery Tracking | Should Have     | 8            |
| US11     | Receive Delivery Notifications | Delivery Tracking | Could Have      | 5            |
| US12     | View Order History             | Delivery Tracking | Could Have      | 3            |

### 4. Fibonacci Story Point Scale

The team uses the Fibonacci sequence for relative estimation.

| Story Points | Complexity | Explanation                            |
| ------------ | ---------- | -------------------------------------- |
| 1            | Very Low   | Very simple functionality              |
| 2            | Low        | Small amount of work                   |
| 3            | Medium     | Straightforward functionality          |
| 5            | Moderate   | Requires multiple steps                |
| 8            | High       | Complex functionality with more effort |
| 13           | Very High  | Very large or uncertain functionality  |

### 5. Planning Poker

Planning Poker is a collaborative estimation technique used by Scrum teams.

**Steps followed:**

1. The Product Owner explains the user story.
2. Developers discuss the requirements and clarify doubts.
3. Each Developer selects a Fibonacci story point privately.
4. All Developers reveal their estimates together.
5. If estimates differ, the team discusses the reasons.
6. The team estimates again and agrees on a final story point.

**Example - US08: Make Online Payment**

- Developer 1 estimates: 5 points.
- Developer 2 estimates: 8 points.
- Developer 3 estimates: 13 points.
- Discussion: Payment integration involves transaction processing, payment verification and failure handling.
- Final agreed estimate: 8 story points.

The estimates above are an illustrative Planning Poker exercise for this assignment.

### 6. Reference Story Justification

**Reference Story: US01 - Browse Grocery Categories**

**Estimated Story Points: 3**

US01 is selected as the reference story because it represents a straightforward feature with limited complexity.

The functionality involves displaying grocery categories and allowing customers to select a category.

The team can compare other user stories against this reference to understand their relative complexity.

For example:

- US01 - Browse Grocery Categories: 3 points.
- US02 - Search Products: 5 points, because it involves search functionality.
- US08 - Make Online Payment: 8 points, because it involves payment processing and transaction handling.

### 7. Total Backlog Estimation

| Epic                   | Total Story Points |
| ---------------------- | ------------------ |
| Browse and Search      | 14                 |
| Cart and Checkout      | 21                 |
| Delivery Tracking      | 19                 |
| **Total Backlog Size** | **54**             |

The total estimated backlog size is **54 Story Points**.

### 8. Conclusion

MoSCoW prioritisation helps the team identify essential and optional features. Fibonacci story points and Planning Poker provide a collaborative way to estimate the relative complexity of user stories.

The Online Grocery Delivery Application has three Epics, twelve user stories and a total estimated backlog size of 54 Story Points.
