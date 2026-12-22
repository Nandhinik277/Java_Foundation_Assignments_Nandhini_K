# Day 3 - Agile and Scrum

## Set 1 - Online Grocery Delivery Application

### Task 4 - Acceptance Criteria

### 1. Introduction

Acceptance criteria define the conditions that a user story must satisfy to be considered complete. They are written in Given, When and Then format to describe the starting condition, user action and expected result.

- **Given:** Describes the initial condition.
- **When:** Describes the action performed by the user.
- **Then:** Describes the expected outcome.

### 2. Acceptance Criteria

### US01 - Browse Grocery Categories

**Scenario 1: Display Grocery Categories**

**Given:** The customer has opened the grocery application.

**When:** The customer selects the Browse Categories option.

**Then:** The application displays available grocery categories such as Fruits, Vegetables, Dairy and Snacks.

**Scenario 2: Select a Category**

**Given:** The grocery categories are displayed.

**When:** The customer selects the Vegetables category.

**Then:** The application displays the products available under Vegetables.

### US02 - Search Products

**Scenario 1: Search for an Available Product**

**Given:** The customer is on the product search page.

**When:** The customer enters "Milk" in the search box and clicks Search.

**Then:** The application displays products matching the search term.

**Scenario 2: Search for an Unavailable Product (Negative Scenario)**

**Given:** The customer is on the product search page.

**When:** The customer searches for a product that does not exist.

**Then:** The application displays a message stating "No products found."

### US05 - Add Products to Cart

**Scenario 1: Add a Product to Cart**

**Given:** The customer is viewing an available grocery product.

**When:** The customer clicks the Add to Cart button.

**Then:** The selected product is added to the shopping cart and the cart count is updated.

**Scenario 2: Add an Out-of-Stock Product (Negative Scenario)**

**Given:** The customer is viewing a product that is out of stock.

**When:** The customer attempts to add the product to the cart.

**Then:** The application prevents the addition and displays an out-of-stock message.

### US07 - Select Delivery Address

**Scenario 1: Select a Saved Address**

**Given:** The customer has saved delivery addresses.

**When:** The customer selects an available address during checkout.

**Then:** The selected address is saved for the current order.

**Scenario 2: No Saved Address Available**

**Given:** The customer has no saved delivery address.

**When:** The customer proceeds to the address selection page.

**Then:** The application allows the customer to enter a new delivery address.

### US08 - Make Online Payment

**Scenario 1: Successful Payment**

**Given:** The customer has confirmed the cart and selected a delivery address.

**When:** The customer selects an available payment method and completes the payment successfully.

**Then:** The application confirms the order and displays the payment success message.

**Scenario 2: Failed Payment (Negative Scenario)**

**Given:** The customer is on the payment page.

**When:** The payment transaction fails.

**Then:** The application displays a payment failure message and allows the customer to retry payment.

### 3. Summary

- Acceptance criteria have been prepared for five user stories.
- Each story contains clear Given, When and Then conditions.
- Both positive and negative scenarios are included.
- These criteria help Developers understand expected functionality and help testers verify the application.

### 4. Conclusion

Acceptance criteria provide a clear understanding of when a user story is complete. Using Given, When and Then makes requirements understandable, measurable and testable.