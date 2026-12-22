
# Task 3 - INVEST Review

## 1. Introduction

INVEST is a set of six criteria used to evaluate user stories in Agile development. It helps ensure that user stories are clear, valuable, manageable and testable.

INVEST stands for:

- **I - Independent:** The story should be as independent as possible from other stories.
- **N - Negotiable:** The story should allow discussion between the Product Owner and Developers.
- **V - Valuable:** The story should provide value to the customer or business.
- **E - Estimable:** The effort required to complete the story should be understandable.
- **S - Small:** The story should be small enough to complete within a Sprint.
- **T - Testable:** The story should have clear conditions to verify its completion.

## 2. INVEST Evaluation of User Stories

The following table evaluates all 12 user stories created in Task 2.

| Story ID | User Story                     | I   | N   | V   | E   | S   | T   | Result            |
| -------- | ------------------------------ | --- | --- | --- | --- | --- | --- | ----------------- |
| US01     | Browse Grocery Categories      | Yes | Yes | Yes | Yes | Yes | Yes | Pass              |
| US02     | Search Products                | Yes | Yes | Yes | Yes | Yes | Yes | Pass              |
| US03     | Filter Products by Price       | Yes | Yes | Yes | Yes | Yes | Yes | Pass              |
| US04     | View Product Details           | Yes | Yes | Yes | Yes | Yes | Yes | Pass              |
| US05     | Add Products to Cart           | Yes | Yes | Yes | Yes | Yes | Yes | Pass              |
| US06     | Update Cart Quantity           | Yes | Yes | Yes | Yes | Yes | Yes | Pass              |
| US07     | Select Delivery Address        | Yes | Yes | Yes | Yes | Yes | Yes | Pass              |
| US08     | Make Online Payment            | Yes | Yes | Yes | Yes | Yes | No  | Needs Improvement |
| US09     | View Order Status              | Yes | Yes | Yes | Yes | Yes | Yes | Pass              |
| US10     | Track Delivery                 | Yes | Yes | Yes | No  | No  | No  | Needs Improvement |
| US11     | Receive Delivery Notifications | Yes | Yes | Yes | Yes | Yes | Yes | Pass              |
| US12     | View Order History             | Yes | Yes | Yes | Yes | Yes | Yes | Pass              |

## 3. Stories That Need Improvement

### US08 - Make Online Payment

**Original User Story:**

As a customer, I want to make payments securely through online payment methods, so that I can complete my grocery purchase.

**Problem Identified:**

The story does not clearly specify how payment completion or failure will be verified. Therefore, its testability needs improvement.

**Improved User Story:**

As a customer, I want to select an available payment method and complete payment for my order, so that I can confirm my grocery purchase.

**Improvement:**

The improved story makes the payment action clearer and allows Developers to define test cases for successful and failed payments.

### US10 - Track Delivery

**Original User Story:**

As a customer, I want to track my grocery delivery, so that I know when my order will arrive.

**Problem Identified:**

The story is too broad because it does not specify what delivery information should be displayed. Real-time tracking, location updates and estimated arrival time could make it too large for one Sprint.

**Improved User Story:**

As a customer, I want to view the current delivery status and estimated arrival time of my order, so that I can know when to expect my grocery delivery.

**Improvement:**

The improved story clearly defines the information the customer needs to see. It is easier to estimate, implement and test.

## 4. Summary

- Evaluated all 12 user stories using the six INVEST criteria.
- Identified US08 and US10 as stories that need improvement.
- Rewrote both stories to make them clearer and easier to test.
- INVEST evaluation helps the team create better user stories before Sprint Planning.

## 5. Conclusion

The INVEST review ensures that user stories are independent, negotiable, valuable, estimable, small and testable. By reviewing and improving user stories, the Agile team can prepare a clear and manageable Product Backlog for Sprint Planning.
