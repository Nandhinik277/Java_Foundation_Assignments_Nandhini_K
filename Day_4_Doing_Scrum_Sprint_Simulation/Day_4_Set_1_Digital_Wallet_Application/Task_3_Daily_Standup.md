
# Day 4 – Doing Scrum – Sprint Simulation

## Set 1 – Digital Wallet Application

## Task 3 – Daily Stand-up Updates for Three Team Members

### 1. Introduction

The Daily Scrum is a 15-minute event conducted by the Developers to inspect progress toward the Sprint Goal and plan their work for the next day.

The following updates represent the Daily Stand-up meeting conducted on Day 3 of the 10-day sprint.

Each team member reports:

- What was completed yesterday?
- What will be done today?
- Are there any impediments or blockers?

### 2. Developer A – Secure Customer Login

**Yesterday:**

- Reviewed the login requirements and acceptance criteria.
- Completed the login page layout.
- Implemented basic input validation for username and password.

**Today:**

- Integrate the login interface with the authentication API.
- Test successful and unsuccessful login scenarios.
- Handle authentication error messages.

**Impediment:**

- The authentication API test credentials have not yet been provided.
- This prevents the developer from completing end-to-end login testing.

**Required Action:** The Scrum Master will contact the API team and help obtain the required test credentials.

### 3. Developer B – View Wallet Balance

**Yesterday:**

- Reviewed the wallet balance requirements.
- Completed the wallet balance display component.
- Analysed the expected balance API response.

**Today:**

- Integrate the balance retrieval service.
- Display the latest wallet balance.
- Implement loading and error-handling messages.

**Impediment:**

- The API response sometimes contains a null currency field.
- The expected fallback behaviour needs clarification.

**Required Action:** The developer will discuss the API response contract with the API owner and confirm the expected currency-handling rule.

### 4. Developer C – View Transaction History

**Yesterday:**

- Reviewed transaction history requirements.
- Designed the transaction list interface.
- Identified the transaction details required for display.

**Today:**

- Integrate the transaction history API.
- Implement transaction sorting and pagination.
- Test transaction display with sample records.

**Impediment:**

- The testing environment does not contain sufficient transaction records to validate pagination properly.

**Required Action:** The Scrum Master will coordinate with the QA team to arrange sufficient test data.

### 5. Consolidated Impediment Log

| ID     | Impediment                                  | Impact                                   | Responsible Person       | Proposed Resolution                    |
| ------ | ------------------------------------------- | ---------------------------------------- | ------------------------ | -------------------------------------- |
| IMP-01 | Authentication test credentials unavailable | Blocks end-to-end login testing          | Scrum Master / API owner | Obtain approved test credentials       |
| IMP-02 | Null currency field in balance API          | Unclear wallet balance display behaviour | Developer B / API owner  | Confirm API contract and fallback rule |
| IMP-03 | Insufficient transaction test records       | Prevents complete pagination testing     | Developer C / QA team    | Generate sufficient test records       |

### 6. Scrum Master's Responsibilities

The Scrum Master supports the team by:

1. Helping identify and remove impediments.
2. Coordinating with external teams when dependencies block development.
3. Ensuring that the Daily Scrum remains focused and within 15 minutes.
4. Encouraging collaboration and transparency.
5. Helping the team maintain progress toward the Sprint Goal.

The Scrum Master does not assign individual work or take ownership of all technical problems. Developers remain responsible for managing their work.

### 7. Conclusion

The Day 3 Daily Stand-up helped identify three important impediments affecting authentication, wallet balance integration and transaction history testing.

The team identified the required follow-up actions to remove these blockers and continue working toward the Digital Wallet Application Sprint Goal.
