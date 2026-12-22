# Day 3 - Agile and Scrum

## Set 3 - Hospital Appointment Booking Application

### Task 4 - Acceptance Criteria

### 1. Introduction

Acceptance criteria define the conditions that must be satisfied for a user story to be considered complete.

- **Given:** Initial situation.
- **When:** Action performed by the user.
- **Then:** Expected result.

### 2. Appointment Booking – US04

**Scenario 1 – Successful Booking**

Given a patient has selected a doctor and an available time slot,

When the patient confirms the appointment,

Then the system should book the appointment and display a confirmation message.

**Scenario 2 – Slot Already Taken (Negative Scenario)**

Given a patient has selected an appointment slot,

When another patient books the same slot before confirmation,

Then the system should prevent the booking and display a message asking the patient to select another slot.

**Scenario 3 – Missing Information**

Given a patient is on the appointment booking page,

When the patient submits the form without entering mandatory details,

Then the system should display validation messages for the missing information.

### 3. Appointment Cancellation – US08

**Scenario 1 – Successful Cancellation**

Given a patient has an existing appointment,

When the patient selects Cancel Appointment and confirms the action,

Then the system should cancel the appointment and release the time slot.

**Scenario 2 – Cancellation Confirmation**

Given a patient has successfully cancelled an appointment,

When the cancellation process is completed,

Then the system should display a cancellation confirmation message.

**Scenario 3 – Invalid Appointment**

Given a patient does not have an active appointment,

When the patient attempts to cancel an invalid appointment,

Then the system should display an appropriate error message.

### 4. Expected Results

- Available appointment slots should be booked successfully.
- Already occupied slots should not be booked again.
- Mandatory information should be validated.
- Cancelled appointments should release their slots.
- Patients should receive clear confirmation and error messages.

### 5. Conclusion

The Given / When / Then acceptance criteria define the expected behaviour of the appointment booking and cancellation features. They help developers understand requirements and testers verify both successful and negative scenarios.