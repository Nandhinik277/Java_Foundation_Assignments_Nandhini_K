
# Day 4 – Doing Scrum – Sprint Simulation

## Set 1 – Digital Wallet Application

## Task 6 – Sprint Retrospective and Definition of Done to Build Pipeline Mapping

### Part A – Sprint Retrospective

### 1. Introduction

A Sprint Retrospective is a Scrum event conducted at the end of a sprint. It provides an opportunity for the Scrum Team to inspect how the sprint went and identify improvements for future sprints.

The Digital Wallet development team conducted its retrospective after completing the 10-day sprint.

### 2. What Went Well?

1. The team completed all 21 planned story points within the 10-day sprint.
2. Team members collaborated effectively during development and testing.
3. The Daily Stand-up helped identify impediments related to authentication, wallet balance and transaction history.
4. Developers coordinated with the API and QA teams to address technical dependencies.
5. The team recovered from the temporary delay experienced on Day 4.

### 3. What Needs Improvement?

1. API dependencies should be identified and resolved earlier during sprint planning.
2. Sufficient test data should be prepared before integration testing begins.
3. The team should monitor work progress regularly to identify delays early.
4. Changes in business requirements should be evaluated carefully before modifying sprint scope.
5. Code reviews and testing should be planned throughout the sprint rather than postponed until the end.

### 4. Action Items

The team identified two improvement actions for the next sprint.

| Action Item | Description                                                                                                    | Owner                         | Target                        |
| ----------- | -------------------------------------------------------------------------------------------------------------- | ----------------------------- | ----------------------------- |
| Action 1    | Prepare and validate API contracts, authentication credentials and test data before sprint development begins. | Developer A and API Team Lead | Before the next sprint starts |
| Action 2    | Introduce daily progress monitoring and ensure code reviews and automated tests are completed continuously.    | Scrum Master and QA Lead      | Throughout the next sprint    |

### 5. Expected Benefits

- Reduced delays caused by external dependencies.
- Better coordination between development and testing teams.
- Earlier identification of technical problems.
- Improved code quality.
- More predictable sprint delivery.

### Part B – Definition of Done and Build Pipeline Mapping

### 6. Introduction

The Definition of Done (DoD) is a shared understanding of the quality standards that a product increment must satisfy before it can be considered complete.

The Digital Wallet team integrates its Definition of Done with a DevOps build pipeline to maintain software quality and ensure reliable delivery.

### 7. Definition of Done

A user story is considered Done only when:

1. All agreed acceptance criteria are satisfied.
2. The implementation follows coding standards.
3. The code builds successfully.
4. Required unit and integration tests pass.
5. No critical or high-severity defects remain.
6. Code review is completed and approved.
7. Changes are successfully merged into the target branch.
8. Relevant technical documentation is updated.

### 8. Mapping Definition of Done to the Build Pipeline

| Pipeline Stage | Activities                                                                                           | Definition of Done Check                                      |
| -------------- | ---------------------------------------------------------------------------------------------------- | ------------------------------------------------------------- |
| Build          | Compile the application, resolve dependencies and generate build artifacts.                          | Application builds successfully without compilation errors.   |
| Test           | Execute unit tests, integration tests and automated quality checks.                                  | Required tests pass and no critical defects remain.           |
| Review         | Perform peer code review and verify coding standards and implementation quality.                     | Code review is approved and required changes are addressed.   |
| Merge          | Merge approved changes into the target integration branch using the team's version-control workflow. | Changes are successfully merged without unresolved conflicts. |

### 9. Pipeline Workflow

**Build → Test → Review → Merge**

**Build Stage:**\
The source code is compiled and dependencies are checked. A successful build confirms that the application can be generated correctly.

**Test Stage:**\
Automated unit and integration tests are executed. Test failures must be resolved before proceeding.

**Review Stage:**\
Another developer reviews the code to verify readability, correctness, security and adherence to coding standards.

**Merge Stage:**\
After successful testing and approval, the changes are merged into the target branch. The team verifies that the integrated code continues to build successfully.

### 10. How the Pipeline Supports the Definition of Done

The pipeline automates important quality checks and reduces the possibility of incomplete or defective code entering the main codebase.

- Automated builds identify compilation problems early.
- Automated tests detect functional defects.
- Code reviews improve maintainability and code quality.
- Controlled merging protects the shared codebase from unreviewed changes.

The pipeline provides evidence that the required quality checks have been completed.

However, the pipeline alone does not establish the Definition of Done. The Scrum Team must agree on the complete quality criteria, including acceptance criteria, documentation and any additional testing requirements.

### 11. Conclusion

The Sprint Retrospective helped the Digital Wallet team identify strengths, improvement areas and two actionable improvements for the next sprint.

Mapping the Definition of Done to the Build, Test, Review and Merge pipeline supports continuous integration, software quality and reliable delivery.

Together, continuous improvement and automation help the team deliver a potentially usable product increment at the end of each sprint.
