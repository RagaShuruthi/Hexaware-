# Definition of Ready (DoR) & Definition of Done (DoD)
**Project:** Online Grocery Delivery Application (`OGD`)  
**Jira Task:** `OGD-16`

---

## Definition of Ready (DoR)
Before a user story is pulled into a Sprint, it must meet all of the following criteria:
1. Written in clear `As a / I want / so that` format with business value understood.
2. Acceptance criteria defined in `Given / When / Then` format (including edge/negative cases).
3. Passes the **INVEST** criteria (Independent, Negotiable, Valuable, Estimable, Small enough to finish within one Sprint, Testable).
4. Estimated in Fibonacci Story Points by the team via Planning Poker.
5. Dependencies (e.g., payment gateway API keys, UI mockups) identified and unblocked.
6. Prioritised by the Product Owner in the Product Backlog.

---

## Definition of Done (DoD)
A user story is considered **Done** only when all of the following are complete:
1. Code is written, peer-reviewed, and merged into `main` with no critical lint or build warnings.
2. Unit tests and integration tests are written and passing (minimum 80% coverage on new logic).
3. All `Given / When / Then` acceptance criteria verified by QA on the staging environment.
4. No open Severity-1 or Severity-2 defects remain.
5. UI/UX matches approved designs and works across supported mobile and web viewports.
6. Product Owner has reviewed and accepted the story during or before the Sprint Review.
