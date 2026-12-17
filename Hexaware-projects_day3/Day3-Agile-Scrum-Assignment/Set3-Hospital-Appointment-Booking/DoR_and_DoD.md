# Definition of Ready (DoR) & Definition of Done (DoD) – Hospital Appointment Booking
**Project:** Hospital Appointment Booking Application (`HAB`)

---

## Definition of Ready (DoR) – 6 Checklist Items
1. Story is written in `As a / I want / so that` format with a clear user persona.
2. Story passes **INVEST** (Independent, Negotiable, Valuable, Estimable, Small, Testable).
3. `Given / When / Then` acceptance criteria are written, including negative/edge cases (e.g., `'slot already taken'`).
4. Story is estimated in Fibonacci Story Points by the whole team via Planning Poker.
5. UI wireframes/mockups and API contracts (e.g., Hospital Information System endpoints) are attached or available.
6. Story is prioritised by the Product Owner in the Product Backlog.

---

## Definition of Done (DoD) – 6 Checklist Items
1. Code is complete, peer-reviewed, and merged into `main` with a green CI build.
2. Unit tests and API/UI automated tests pass with minimum 80% coverage on new code.
3. All `Given / When / Then` acceptance criteria are verified by QA on a staging device (iOS & Android).
4. Performance and concurrency checks pass (e.g., double-booking prevention verified; lists load in under 2 seconds).
5. Zero open Severity-1 or Severity-2 defects remain.
6. Product Owner has reviewed and accepted the story.
