

# Day 4 – Doing Scrum – Sprint Simulation

## Set 2 – Airline Web Check-in – Blocked Dependency

## Task 2 – Sprint Goal and Story Selection

### 1. Introduction

Sprint Planning is used to define the Sprint Goal and select Product Backlog items that the Developers believe can be completed within the sprint.

For the Airline Web Check-in application, the team plans an eight-working-day sprint with six members and an effective capacity of 268.8 hours.

The provisional planning target is 30 story points.

### 2. Sprint Goal

**Sprint Goal:**

To improve the airline's web check-in experience by enabling passengers to retrieve their bookings, select available seats, update passenger details and download boarding passes through a reliable and user-friendly interface.

The team will prioritize stories that can be completed independently of the unavailable payment-gateway sandbox.

### 3. Product Backlog

The following backlog is prepared for sprint planning.

| Story ID | User Story                                                                                                               | Story Points | Priority |
| -------- | ------------------------------------------------------------------------------------------------------------------------ | ------------ | -------- |
| AIR-01   | As a passenger, I want to retrieve my booking using my PNR and surname so that I can access my reservation.              | 5            | High     |
| AIR-02   | As a passenger, I want to view the available seats so that I can choose a suitable seat.                                 | 5            | High     |
| AIR-03   | As a passenger, I want to select a free seat so that I can confirm my seat preference.                                   | 5            | High     |
| AIR-04   | As a passenger, I want to update my contact details so that the airline can reach me.                                    | 3            | Medium   |
| AIR-05   | As a passenger, I want to download my boarding pass so that I can use it during airport entry and boarding.              | 5            | High     |
| AIR-06   | As a passenger, I want to purchase a paid seat upgrade through the payment gateway so that I can access premium seating. | 8            | High     |
| AIR-07   | As a passenger, I want to receive check-in confirmation so that I know my check-in is successful.                        | 3            | Medium   |
| AIR-08   | As an administrator, I want to view check-in statistics so that I can monitor passenger check-in activity.               | 5            | Low      |

### 4. Selected Sprint Backlog

The team selects the following stories for the sprint.

| Story ID  | Selected Story                   | Story Points |
| --------- | -------------------------------- | ------------ |
| AIR-01    | Retrieve booking                 | 5            |
| AIR-02    | View available seats             | 5            |
| AIR-03    | Select a free seat               | 5            |
| AIR-04    | Update passenger contact details | 3            |
| AIR-05    | Download boarding pass           | 5            |
| AIR-07    | Receive check-in confirmation    | 3            |
| **Total** | <br>                             | **26**       |

Total Selected Story Points = 26.

The selected workload is within the provisional 30-point planning target.

AIR-06 is excluded because it depends on the unavailable payment-gateway sandbox. AIR-08 is deferred because it is lower priority than passenger-facing check-in functionality.

### 5. Definition of Ready (DoR)

Definition of Ready is a checklist used to verify whether a Product Backlog item contains sufficient information for the Developers to start working on it.

A story is considered Ready when:

1. The user story is clearly written.
2. Business requirements are understood.
3. Acceptance criteria are documented.
4. Dependencies are identified.
5. Required designs and API details are available.
6. The story is estimated by the Developers.
7. The story is small enough to complete within the sprint.

### 6. DoR Verification for Selected Stories

| Story ID | Clear Requirement | Acceptance Criteria | Dependencies Identified | Estimate Available | DoR Status |
| -------- | ----------------- | ------------------- | ----------------------- | ------------------ | ---------- |
| AIR-01   | Yes               | Yes                 | Yes                     | Yes                | Ready      |
| AIR-02   | Yes               | Yes                 | Yes                     | Yes                | Ready      |
| AIR-03   | Yes               | Yes                 | Yes                     | Yes                | Ready      |
| AIR-04   | Yes               | Yes                 | Yes                     | Yes                | Ready      |
| AIR-05   | Yes               | Yes                 | Yes                     | Yes                | Ready      |
| AIR-07   | Yes               | Yes                 | Yes                     | Yes                | Ready      |

The above Ready statuses assume that the team has reviewed and approved the corresponding requirements, acceptance criteria, API contracts and dependencies during refinement.

### 7. Blocked Story Assessment

**AIR-06 – Paid Seat Upgrade**

- Requirement: Passengers should be able to purchase premium seats.
- Dependency: Payment-gateway sandbox.
- Current Issue: The sandbox is unavailable.
- Impact: Payment integration and end-to-end testing cannot be completed reliably.
- Decision: Do not include AIR-06 in the current sprint commitment until the dependency is resolved and the story satisfies the Definition of Ready.

### 8. Conclusion

The Airline Web Check-in team selects six stories totaling 26 story points against its provisional 30-point planning target.

The selected stories support the Sprint Goal and have been checked against the Definition of Ready.

The paid seat-upgrade story is excluded because of the unavailable payment-gateway sandbox. This helps the team maintain a realistic sprint commitment while continuing development on independent functionality.
