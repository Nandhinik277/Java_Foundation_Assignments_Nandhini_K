

# Day 3 - Agile and Scrum

## Set 2 - Insurance Claims Portal

### Task 3 - INVEST Review

### 1. Introduction

INVEST is a set of six principles used to evaluate the quality of user stories in Agile development. It helps ensure that user stories are clear, manageable, valuable and testable.

INVEST stands for:

- **I - Independent:** A story should be developed independently wherever possible.
- **N - Negotiable:** A story should allow discussion and changes between the Product Owner and development team.
- **V - Valuable:** A story should provide value to the customer or business.
- **E - Estimable:** The development team should be able to estimate the effort required.
- **S - Small:** A story should be small enough to complete within a sprint.
- **T - Testable:** A story should have clear conditions to verify whether it is completed.

### 2. INVEST Review of Existing User Stories

The following table evaluates the 12 user stories created in Task 2.

| User Story                                     | Independent       | Negotiable | Valuable | Estimable         | Small             | Testable |
| ---------------------------------------------- | ----------------- | ---------- | -------- | ----------------- | ----------------- | -------- |
| US01 - Register a new claim                    | Needs improvement | Yes        | Yes      | Needs improvement | No                | Yes      |
| US02 - Enter policy details                    | Yes               | Yes        | Yes      | Yes               | Yes               | Yes      |
| US03 - Provide incident details                | Yes               | Yes        | Yes      | Yes               | Yes               | Yes      |
| US04 - Upload supporting documents             | Needs improvement | Yes        | Yes      | Needs improvement | No                | Yes      |
| US05 - View uploaded documents                 | Yes               | Yes        | Yes      | Yes               | Yes               | Yes      |
| US06 - Replace incorrect documents             | Yes               | Yes        | Yes      | Yes               | Yes               | Yes      |
| US07 - View claim status                       | Yes               | Yes        | Yes      | Yes               | Needs improvement | Yes      |
| US08 - View claim history                      | Yes               | Yes        | Yes      | Yes               | Yes               | Yes      |
| US09 - View claim remarks                      | Yes               | Yes        | Yes      | Yes               | Yes               | Yes      |
| US10 - Receive approval notification           | Yes               | Yes        | Yes      | Yes               | Yes               | Yes      |
| US11 - Receive rejection notification          | Yes               | Yes        | Yes      | Yes               | Yes               | Yes      |
| US12 - Receive settlement payment notification | Yes               | Yes        | Yes      | Yes               | Yes               | Yes      |

### 3. Identification of Large User Stories

Some user stories are too broad and may require multiple activities to complete.

**US01 - Register a new claim**

This story may include entering claim information, validating the details, submitting the claim and generating a claim reference number. Completing all these activities together may make the story too large.

**US04 - Upload supporting documents**

This story may include selecting files, uploading multiple documents, validating file types and sizes, and confirming successful uploads. It can be divided into smaller stories.

**US07 - View claim status**

This story may become too broad if it includes current status, detailed claim progress and the complete history of status changes. These outcomes should be clearly separated.

### 4. Splitting Large Stories Vertically

Large stories should be split into smaller stories that each deliver meaningful value to the user.

Vertical splitting means dividing a feature based on complete user-visible outcomes rather than separating frontend, backend and database development activities.

#### US01 - Register a New Claim

**Original Story:**

As a policyholder, I want to register a new claim so that I can request insurance support.

**Split Stories:**

**US01A - Enter Basic Claim Information**

As a policyholder, I want to enter the basic claim information so that I can provide the details needed to start my claim.

**US01B - Submit a Claim and Receive a Reference Number**

As a policyholder, I want to submit my claim and receive a claim reference number so that I can identify and track my request.

#### US04 - Upload Supporting Documents

**Original Story:**

As a policyholder, I want to upload supporting documents so that I can provide evidence for my insurance claim.

**Split Stories:**

**US04A - Upload a Required Document**

As a policyholder, I want to upload a required document so that I can provide evidence for my claim.

**US04B - View Document Upload Confirmation**

As a policyholder, I want to see confirmation after uploading a document so that I know it was successfully submitted.

#### US07 - View Claim Status

**Original Story:**

As a policyholder, I want to view my claim status so that I can understand the progress of my insurance claim.

**Split Stories:**

**US07A - View Current Claim Status**

As a policyholder, I want to view the current status of my claim so that I know whether it is submitted, under review, approved or rejected.

**US07B - View Claim Progress Details**

As a policyholder, I want to view the progress details of my claim so that I can understand the latest updates.

### 5. Review of the Split User Stories

| Split Story                                       | User Value                                                | Small | Testable |
| ------------------------------------------------- | --------------------------------------------------------- | ----- | -------- |
| US01A - Enter Basic Claim Information             | Allows the policyholder to provide initial claim details  | Yes   | Yes      |
| US01B - Submit Claim and Receive Reference Number | Allows the policyholder to submit a claim and identify it | Yes   | Yes      |
| US04A - Upload a Required Document                | Allows the policyholder to provide supporting evidence    | Yes   | Yes      |
| US04B - View Document Upload Confirmation         | Confirms that the document was uploaded successfully      | Yes   | Yes      |
| US07A - View Current Claim Status                 | Shows the current stage of the claim                      | Yes   | Yes      |
| US07B - View Claim Progress Details               | Helps the policyholder understand claim updates           | Yes   | Yes      |

Each split story provides a meaningful user outcome and can be discussed, estimated and tested separately.

### 6. Benefits of Vertical Story Splitting

- Delivers useful functionality in smaller increments.
- Makes user stories easier to estimate and complete.
- Helps the team test each feature independently.
- Allows the Product Owner to prioritise smaller pieces of functionality.
- Reduces the risk of carrying incomplete large stories into the next sprint.
- Provides visible value to the policyholder after each completed story.

### 7. Conclusion

The INVEST review helped identify large user stories in the Insurance Claims Portal backlog. The claim registration, document upload and claim status stories were selected for improvement.

These stories were split vertically into smaller stories based on user-visible outcomes rather than technical layers. This makes the backlog easier to understand, estimate, prioritise and test. It also supports incremental delivery of valuable features during each sprint.

