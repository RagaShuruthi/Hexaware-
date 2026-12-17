# Day 3 Stand-up and Impediment Log – Set 1: Digital Wallet

## Day 3 stand-up updates

### Developer 1 – Frontend
- **Yesterday:** Finished the wallet top-up screen and checked the amount field validation for DW-01.
- **Today:** I will work on the recipient phone-number search screen for DW-02.
- **Impediment:** I need the final backend error messages for an invalid or unregistered phone number.

### Developer 2 – Backend
- **Yesterday:** Completed the top-up API and checked the successful payment response for DW-01.
- **Today:** I will continue the wallet transfer operation, including the debit and credit entries for DW-02.
- **Impediment:** No current blocker.

### Developer 4 – QA
- **Yesterday:** Tested the wallet balance and transaction history for DW-03.
- **Today:** I will prepare transfer test cases and check the top-up flow on the test environment.
- **Impediment:** The SMS test account credentials have expired, so I cannot verify the DW-04 notification delivery yet.

## Impediment log

| ID | Raised | Impediment | Impact | Owner | Next action | Status |
|---|---|---|---|---|---|---|
| IMP-01 | Day 3 | SMS test account credentials expired | QA cannot verify DW-04 alerts | Scrum Master | Contact the test-environment administrator and request working credentials | Open |
| IMP-02 | Day 3 | Backend error messages not shared with frontend | DW-02 error handling may be delayed | Backend Developer 2 | Share the agreed error response examples with Developer 1 | In progress |

The Scrum Master follows up on the blockers after the stand-up. The stand-up is for the Developers to plan their work for the day; it is not a meeting where each person reports to a manager.
