
# Day 4 – Doing Scrum – Sprint Simulation

## Set 2 – Airline Web Check-in

### Task 5 – Sprint Review Agenda and Demonstration Script

### 1. Introduction

A Sprint Review is conducted at the end of a sprint to demonstrate the completed product increment, collect stakeholder feedback and discuss future improvements.

The Airline Web Check-in team conducts this review after its eight-working-day sprint.

### 2. Sprint Review Agenda

| No.  | Agenda Item                                | Duration       |
| ---- | ------------------------------------------ | -------------- |
| 1    | Welcome and Sprint Goal review             | 5 minutes      |
| 2    | Summary of completed stories               | 5 minutes      |
| 3    | Demonstration of completed features        | 20 minutes     |
| 4    | Stakeholder feedback and questions         | 10 minutes     |
| 5    | Review of incomplete work and dependencies | 5 minutes      |
| 6    | Discussion of upcoming backlog priorities  | 5 minutes      |
| <br> | **Total**                                  | **50 minutes** |

### 3. Demonstration Script

The team demonstrates the selected sprint stories against their acceptance criteria.

**Story AIR-01 – Retrieve Booking**

- Enter a valid PNR and passenger surname.
- Verify that the correct booking details are displayed.
- Test invalid booking details.
- Acceptance: Valid bookings are retrieved and invalid details display an appropriate error.

**Story AIR-02 – View Available Seats**

- Open the seat-selection page.
- Display available and occupied seats.
- Verify that occupied seats cannot be selected.
- Acceptance: Seat availability is displayed correctly.

**Story AIR-03 – Select a Free Seat**

- Select an available seat.
- Verify that the selected seat is highlighted.
- Attempt to select an occupied seat.
- Acceptance: Passengers can select available seats only.

**Story AIR-04 – Update Contact Details**

- Open passenger details.
- Update the contact information.
- Submit valid details and test invalid input.
- Acceptance: Valid contact details are saved and invalid input is rejected.

**Story AIR-05 – Download Boarding Pass**

- Complete the check-in workflow.
- Generate the boarding pass.
- Download and verify the boarding pass.
- Acceptance: A valid boarding pass is generated and downloadable.

**Story AIR-07 – Check-in Confirmation**

- Complete a successful check-in.
- Verify that confirmation is displayed.
- Check the confirmation details.
- Acceptance: Passengers receive confirmation of successful check-in.

### 4. Incomplete Story Discussion

**AIR-06 – Paid Seat Upgrade**

The payment-gateway sandbox is unavailable. Therefore, the team cannot complete and demonstrate the payment integration.

The story remains incomplete until payment integration and testing satisfy its acceptance criteria.

### 5. Stakeholder Feedback

The Product Owner and stakeholders provide feedback on:

- Ease of booking retrieval.
- Seat selection experience.
- Accuracy of passenger information.
- Boarding-pass generation.
- Check-in confirmation.

The team records feedback as new or updated Product Backlog items.

### 6. Expected Outcome

The Sprint Review demonstrates completed functionality, verifies progress against acceptance criteria and collects stakeholder feedback.

The Product Owner uses the feedback to update and prioritise the Product Backlog for future development.

### 7. Conclusion

The Sprint Review helps stakeholders inspect the product increment and provide feedback. It ensures that future development remains aligned with business requirements and passenger needs.
