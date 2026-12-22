# Day 3 - Agile and Scrum

## Set 2 - Insurance Claims Portal

### Task 4 - Acceptance Criteria

### 1. Introduction

Acceptance criteria are conditions that a user story must satisfy to be accepted as complete. They describe the expected behaviour of the application from the user's perspective.

In Agile, acceptance criteria can be written using the Given / When / Then format.

- **Given:** Describes the initial condition or situation.
- **When:** Describes the action performed by the user.
- **Then:** Describes the expected result.

### 2. User Stories Covered

The following Claim Registration stories are covered in this task:

- US01 - Register a New Claim.
- US02 - Enter Policy Details.
- US03 - Provide Incident Details.
- US01A - Enter Basic Claim Information.
- US01B - Submit a Claim and Receive a Reference Number.

### 3. Acceptance Criteria for US01 - Register a New Claim

**Scenario 1 - Successful Claim Registration**

Given the policyholder is logged into the Insurance Claims Portal and has a valid insurance policy,

When the policyholder enters the required claim details and submits the claim,

Then the system should register the claim and display a confirmation message.

**Scenario 2 - Prevent Duplicate Submission**

Given the policyholder has already submitted a claim,

When the policyholder attempts to submit the same claim again,

Then the system should prevent duplicate submission and display an appropriate message.

### 4. Acceptance Criteria for US02 - Enter Policy Details

**Scenario 1 - Valid Policy Number**

Given the policyholder has an active insurance policy,

When the policyholder enters a valid policy number,

Then the system should retrieve and display the associated policy details.

**Scenario 2 - Invalid Policy Number**

Given the policyholder is entering policy information,

When the policyholder enters a policy number that does not exist,

Then the system should display an error message asking the policyholder to enter a valid policy number.

### 5. Acceptance Criteria for US03 - Provide Incident Details

**Scenario 1 - Valid Incident Details**

Given the policyholder is filling in the claim registration form,

When the policyholder enters a valid incident date and description,

Then the system should accept and save the incident details.

**Scenario 2 - Missing Incident Description**

Given the policyholder is filling in the claim registration form,

When the policyholder leaves the incident description empty and submits the form,

Then the system should display a validation message requesting the missing description.

### 6. Acceptance Criteria for US01A - Enter Basic Claim Information

**Scenario 1 - Enter Required Information**

Given the policyholder is on the claim registration page,

When the policyholder enters all mandatory claim information,

Then the system should allow the policyholder to proceed to the next step.

**Scenario 2 - Missing Mandatory Information**

Given the policyholder is on the claim registration page,

When the policyholder attempts to proceed without entering mandatory information,

Then the system should highlight the missing fields and display validation messages.

### 7. Acceptance Criteria for US01B - Submit a Claim and Receive a Reference Number

**Scenario 1 - Successful Claim Submission**

Given the policyholder has entered valid claim information,

When the policyholder confirms and submits the claim,

Then the system should save the claim and generate a unique claim reference number.

**Scenario 2 - Submission Failure**

Given the policyholder has entered valid claim information,

When the claim submission fails because of a system error,

Then the system should display an error message and inform the policyholder that the claim was not submitted successfully.

### 8. Negative Scenarios

Negative scenarios describe situations where the application must prevent invalid actions or handle failures correctly.

The following negative scenarios are included:

1. Submitting a claim without mandatory information.
2. Entering an invalid insurance policy number.
3. Providing an empty incident description.
4. Attempting to submit the same claim twice.
5. Submitting a claim when a system error occurs.

The system should provide clear error messages and prevent incorrect or incomplete claim registration.

### 9. Conclusion

Acceptance criteria define the expected behaviour of the Insurance Claims Portal. Given / When / Then scenarios help the development team understand requirements clearly and enable testers to verify successful operations and validation failures. These criteria improve the quality and reliability of the claim registration process.