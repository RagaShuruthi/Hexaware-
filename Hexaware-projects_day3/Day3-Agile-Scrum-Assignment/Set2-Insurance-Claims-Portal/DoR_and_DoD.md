# Definition of Done (DoD) – Insurance Claims Portal
**Project:** Insurance Claims Portal (`ICP`)  
**Board Columns (Story States):** `To Do` → `In Progress` → `In Review` → `Done`

---

## Definition of Done (DoD)
A user story is considered **Done** only when all of the following are complete:
1. Code is peer-reviewed and merged to `main` with CI build passing.
2. Unit and API integration tests are passing (minimum 80% coverage on new logic).
3. All `Given / When / Then` acceptance criteria (including validation failure scenarios) are verified by QA.
4. Security and input-validation checks pass (no PII exposed in application logs).
5. Zero open Critical or High severity defects remain.
6. Accepted by the Product Owner.
