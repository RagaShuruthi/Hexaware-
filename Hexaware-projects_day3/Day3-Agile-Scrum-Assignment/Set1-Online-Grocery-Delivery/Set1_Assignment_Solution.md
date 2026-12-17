# Set 1 – Online Grocery Delivery Application

**Business Scenario:** A regional supermarket chain is launching a grocery ordering and home-delivery application. Management wants an estimated, prioritised backlog before the first sprint begins.

---

## 1. Product Vision Statement & Scrum Roles

### Product Vision Statement (Geoffrey Moore Format)
> **For** busy households and local shoppers in our region  
> **Who** want fresh groceries delivered conveniently without visiting crowded stores,  
> **The** *FreshCart* Online Grocery Delivery App  
> **Is a** mobile and web e-commerce platform  
> **That** lets customers browse real-time store inventory, build carts, pay securely, and track deliveries to their doorstep.  
> **Unlike** generic third-party delivery apps with high markups and inaccurate stock,  
> **Our product** connects directly to our regional stores' live inventory with transparent pricing and guaranteed freshness.

### Scrum Roles & Anti-Patterns

| Scrum Role | Responsibilities in This Project | One Common Anti-Pattern |
|---|---|---|
| **Product Owner (PO)** | Owns the product vision and Product Backlog; prioritises features (e.g., checkout vs. loyalty points) based on customer value; clarifies acceptance criteria. | **The Proxy / Order-Taker PO:** Simply collects feature requests from supermarket executives without saying "no" or prioritising, resulting in a bloated, unprioritised backlog. |
| **Scrum Master (SM)** | Coaches the team on Scrum practices, facilitates Sprint events, removes organisational impediments (e.g., delayed payment gateway API credentials), and shields the team from mid-sprint scope creep. | **The Micromanager / Secretary:** Treats the Daily Scrum as a status-reporting meeting to assign tasks to developers instead of fostering self-organisation. |
| **Developers** | Cross-functional team (frontend, backend, QA, UI/UX) responsible for designing, building, testing, and delivering a potentially releasable Increment every Sprint. | **Siloed / "Throw-It-Over-the-Wall" Work:** Frontend, backend, and QA work separately in mini-waterfalls within the Sprint, leaving testing until the final day and causing incomplete stories. |

---

## 2. Epics & Initial 12 User Stories

### Epics
1. **Epic 1: Browse and Search** – Discovering products, categories, and availability.
2. **Epic 2: Cart and Checkout** – Managing items in cart, delivery slots, and payments.
3. **Epic 3: Delivery Tracking** – Order confirmation, live tracking, and delivery updates.

### Initial 12 User Stories (`As a / I want / so that` format)

| ID | Epic | User Story |
|---|---|---|
| **US-01** | Browse and Search | As a **shopper**, I want to **browse groceries by category (e.g., Dairy, Produce, Bakery)**, so that **I can quickly find the type of items I need**. |
| **US-02** | Browse and Search | As a **shopper**, I want to **search for products by name or brand with auto-suggestions**, so that **I can locate specific items without scrolling through categories**. |
| **US-03** | Browse and Search | As a **shopper**, I want to **see real-time stock availability and price per unit**, so that **I know whether an item is in stock before adding it to my cart**. |
| **US-04** | Browse and Search | As a **shopper**, I want to **filter search results by dietary preference (vegan, gluten-free, organic)**, so that **I only see products that match my household's needs**. |
| **US-05** | Cart and Checkout | As a **shopper**, I want to **add, update quantity, and remove items in my shopping cart**, so that **I can adjust my order before checking out**. |
| **US-06** | Cart and Checkout | As a **shopper**, I want to **select a preferred delivery address and 2-hour delivery time slot**, so that **groceries arrive when someone is home**. |
| **US-07** | Cart and Checkout | As a **shopper**, I want to **apply a promo code or supermarket loyalty voucher at checkout**, so that **I can save money on my order**. |
| **US-08** | Cart and Checkout | As a **shopper**, I want to **pay using credit/debit card, UPI, or cash on delivery**, so that **I can complete my purchase using my preferred payment method**. |
| **US-09** | Delivery Tracking | As a **shopper**, I want to **receive an instant order confirmation with an order ID and summary**, so that **I have proof of my purchase**. |
| **US-10** | Delivery Tracking | As a **shopper**, I want to **view my order's live status (Packed, Out for Delivery, Delivered)**, so that **I know when to expect my groceries**. |
| **US-11** | Delivery Tracking | As a **shopper**, I want to **get push/SMS notifications when the driver is 10 minutes away**, so that **I am ready to receive the delivery at the door**. |
| **US-12** | Delivery Tracking | As a **shopper**, I want to **rate my delivery and report missing or damaged items**, so that **the supermarket can resolve issues and improve service**. |

---

## 3. INVEST Checklist Review & Story Rewrites

### INVEST Evaluation Table
*(I = Independent, N = Negotiable, V = Valuable, E = Estimable, S = Small, T = Testable)*

| ID | I | N | V | E | S | T | Status & Notes |
|---|---|---|---|---|---|---|---|
| **US-01** | Pass | Pass | Pass | Pass | Pass | Pass | Pass |
| **US-02** | Pass | Pass | Pass | Pass | Pass | Pass | Pass |
| **US-03** | Pass | Pass | Pass | Pass | Pass | Pass | Pass |
| **US-04** | Pass | Pass | Pass | Pass | Pass | Pass | Pass |
| **US-05** | Pass | Pass | Pass | Pass | Pass | Pass | Pass |
| **US-06** | Pass | Pass | Pass | Pass | Pass | Pass | Pass |
| **US-07** | Pass | Pass | Pass | Pass | Pass | Pass | Pass |
| **US-08** | Pass | Pass | Fail | Fail | Fail | Fail | **FAIL (Too Large / Not Small or Estimable):** Bundles 3 distinct payment integrations (Card, UPI, Cash on Delivery) into one story. |
| **US-09** | Pass | Pass | Pass | Pass | Pass | Pass | Pass |
| **US-10** | Pass | Pass | Pass | Pass | Pass | Pass | Pass |
| **US-11** | Pass | Pass | Pass | Pass | Pass | Pass | Pass |
| **US-12** | Pass | Pass | Pass | Fail | Fail | Fail | **FAIL (Too Large & Vague):** Combines delivery rating with refund/missing-item dispute workflow; "resolve issues" is not clearly testable. |

### Rewritten Stories (Fixing Failed INVEST Stories)

1. **Rewrite of US-08 (Split into focused, estimable stories; US-08A kept as primary MVP story):**
   - **US-08 (Rewritten):** *As a shopper, I want to pay for my order using a credit or debit card via our payment gateway, so that I can complete my checkout securely online.*
   - *(Follow-up stories US-08B for UPI and US-08C for Cash on Delivery can be scheduled in a later sprint.)*

2. **Rewrite of US-12 (Narrowed & made testable):**
   - **US-12 (Rewritten):** *As a shopper, I want to submit a 1-to-5 star delivery rating and select any missing/damaged items from my order list within 24 hours of delivery, so that customer support receives an actionable issue ticket.*

---

## 4. Acceptance Criteria (Given / When / Then) – 5 Stories (Including 1 Negative Scenario)

### 1. US-02: Product Search with Auto-Suggestions
- **Scenario 1 (Positive):**
  - **Given** the shopper is on the home screen and types `"milk"` into the search bar  
  - **When** at least 2 characters are entered  
  - **Then** a dropdown displays up to 5 matching product suggestions with thumbnail, name, and price within 500ms.
- **Scenario 2 (No Results):**
  - **Given** the shopper types `"xyz123"` into the search bar  
  - **When** no products match the query  
  - **Then** the app displays `"No matching products found. Try another keyword or browse categories."`

### 2. US-05: Cart Management
- **Scenario:**
  - **Given** the shopper has 1 carton of Milk (\$3.00) in the cart  
  - **When** the shopper taps the `+` button to increase the quantity to 2  
  - **Then** the item quantity updates to 2, the line total updates to \$6.00, and the cart subtotal recalculates immediately.

### 3. US-06: Delivery Time Slot Selection
- **Scenario:**
  - **Given** the shopper has selected a saved delivery address within the store's service area  
  - **When** the shopper views available 2-hour delivery slots for today  
  - **Then** only future slots with remaining capacity are selectable, and full or past slots appear disabled.

### 4. US-08 (Rewritten): Card Payment at Checkout *(Includes Negative Scenario)*
- **Scenario 1 (Positive – Valid Payment):**
  - **Given** the shopper is on the checkout page with a valid delivery slot and cart total of \$45.00  
  - **When** the shopper enters valid credit card details and taps `"Pay Now"`  
  - **Then** the payment is authorised, the order is created with status `Confirmed`, and the shopper is redirected to the Order Confirmation screen.
- **Scenario 2 (Negative – Declined Card):**
  - **Given** the shopper is on the checkout page and enters an expired or declined credit card  
  - **When** the shopper taps `"Pay Now"`  
  - **Then** the payment gateway returns a failure response, no order is created, the cart items remain intact, and the message `"Payment declined. Please check your card details or try another card."` is displayed.

### 5. US-10: Live Order Status Tracking
- **Scenario:**
  - **Given** the shopper has an active order with status `Confirmed`  
  - **When** the store packer marks the order as `Packed` and later the driver marks it `Out for Delivery`  
  - **Then** the Order Tracking screen updates the progress timeline in real time to highlight the current stage.

---

## 5. Backlog Prioritisation (MoSCoW) & Planning Poker Estimation

### Reference Story Justification
- **Reference Story:** **US-01 (Browse groceries by category)** = **2 Story Points**
- **Justification:** US-01 is well-understood by the entire team, has no external third-party dependencies (unlike payment gateways or SMS providers), requires straightforward UI + read-only API + unit tests, and represents a small, baseline unit of work against which all other stories can be compared relatively.

### Prioritised & Estimated Backlog Table

| ID | Epic | User Story Summary | MoSCoW Priority | Story Points (Fibonacci) |
|---|---|---|---|---|
| **US-01** | Browse & Search | Browse groceries by category | **Must Have** | **2** *(Reference)* |
| **US-02** | Browse & Search | Search products with auto-suggestions | **Must Have** | **3** |
| **US-03** | Browse & Search | View real-time stock & unit price | **Must Have** | **3** |
| **US-04** | Browse & Search | Filter by dietary preference | **Should Have** | **2** |
| **US-05** | Cart & Checkout | Add, update, and remove cart items | **Must Have** | **3** |
| **US-06** | Cart & Checkout | Select address & 2-hour delivery slot | **Must Have** | **5** |
| **US-07** | Cart & Checkout | Apply promo code / loyalty voucher | **Could Have** | **3** |
| **US-08** | Cart & Checkout | Pay via credit/debit card (rewritten) | **Must Have** | **5** |
| **US-09** | Delivery Tracking | Instant order confirmation & summary | **Must Have** | **2** |
| **US-10** | Delivery Tracking | Live order status timeline | **Must Have** | **5** |
| **US-11** | Delivery Tracking | Push/SMS notification 10 mins away | **Should Have** | **5** |
| **US-12** | Delivery Tracking | Rate delivery & report missing/damaged items (rewritten) | **Could Have** | **3** |
| **Total** | | **12 User Stories** | **8 Must, 2 Should, 2 Could** | **41 Story Points** |

---

## 6. Definition of Ready (DoR) & Definition of Done (DoD)

### Definition of Ready (DoR)
Before a user story is pulled into a Sprint, it must meet all of the following:
1. Written in clear `As a / I want / so that` format with business value understood.
2. Acceptance criteria defined in `Given / When / Then` format (including edge/negative cases).
3. Passes the **INVEST** criteria (small enough to finish within one Sprint).
4. Estimated in Story Points by the team via Planning Poker.
5. Dependencies (e.g., API keys, UI mockups) identified and resolved or unblocked.
6. Prioritised by the Product Owner in the Product Backlog.

### Definition of Done (DoD)
A user story is considered **Done** only when all of the following are complete:
1. Code is written, peer-reviewed, and merged into the main branch with no critical lint/build warnings.
2. Unit tests and integration tests are written and passing (minimum 80% coverage on new logic).
3. All `Given / When / Then` acceptance criteria verified by QA on the staging environment.
4. No open Severity-1 or Severity-2 defects remain.
5. UI/UX matches approved designs and works across supported mobile/web viewports.
6. Product Owner has reviewed and accepted the story during or before the Sprint Review.
