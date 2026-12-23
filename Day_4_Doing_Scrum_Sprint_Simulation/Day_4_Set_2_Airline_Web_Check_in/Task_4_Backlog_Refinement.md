
# Day 4 – Doing Scrum – Sprint Simulation

## Set 2 – Airline Web Check-in

### Task 4 – Backlog Refinement

### 1. Introduction

Backlog refinement is the process of reviewing, clarifying, prioritising and estimating Product Backlog items to prepare them for future sprints.

The team conducts a refinement session to review the next sprint's top five stories.

### 2. Top Five Backlog Stories

| Story ID | User Story                                                                                          | Priority | Initial Estimate |
| -------- | --------------------------------------------------------------------------------------------------- | -------- | ---------------- |
| AIR-06   | As a passenger, I want to purchase a paid seat upgrade so that I can select premium seating.        | High     | 13               |
| AIR-09   | As a passenger, I want to cancel my check-in so that I can make changes to my travel plans.         | High     | 8                |
| AIR-10   | As a passenger, I want to receive check-in notifications so that I stay informed about my booking.  | High     | 5                |
| AIR-11   | As a passenger, I want to view baggage allowance so that I understand the permitted luggage limits. | Medium   | 3                |
| AIR-12   | As a passenger, I want to download my travel itinerary so that I can access my journey details.     | Medium   | 5                |

### 3. Identify the Oversized Story

**AIR-06 – Paid Seat Upgrade**

The original story is estimated at 13 story points because it involves several activities, including seat selection, payment processing, transaction verification and booking updates.

This story is too large to estimate and manage as one backlog item.

### 4. Split the Oversized Story

The team divides AIR-06 into smaller stories.

| New Story ID | Description                                                          | Estimate |
| ------------ | -------------------------------------------------------------------- | -------- |
| AIR-06A      | View available premium seats and their prices.                       | 3        |
| AIR-06B      | Select a premium seat and calculate the upgrade amount.              | 3        |
| AIR-06C      | Process payment through the payment gateway and handle the response. | 5        |
| AIR-06D      | Confirm the upgrade and update the booking after successful payment. | 3        |
| **Total**    | <br>                                                                 | **14**   |

### 5. Re-estimation

Original Estimate = 13 story points.

Revised Estimate = 3 + 3 + 5 + 3 = 14 story points.

The revised estimate is 14 story points because splitting the work revealed additional integration and confirmation activities.

The estimates are provisional and should be validated by the Developers.

### 6. Refinement Decisions

1. Split the oversized AIR-06 story into four smaller stories.
2. Clarify payment failure and successful transaction scenarios.
3. Confirm the payment-gateway API contract and sandbox availability before selecting payment integration work for a sprint.
4. Ensure each story has clear acceptance criteria and identified dependencies.
5. Re-estimate the refined stories with the Developers.

### 7. Conclusion

The refinement session improves backlog clarity and makes work easier to estimate and plan. Splitting AIR-06 into smaller stories helps the team understand its implementation activities and dependencies.

The refined backlog is better prepared for the next sprint.
