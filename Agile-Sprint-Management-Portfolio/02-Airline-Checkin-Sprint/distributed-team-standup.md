# Written Asynchronous Stand-up – Set 2: Airline Web Check-in

## Team and time zones

The team is distributed across India Standard Time (IST, UTC+5:30) and Greenwich Mean Time (GMT, UTC+0). Members post their updates in the team's shared stand-up channel before their own working day gets busy.

### Aarav – Backend (IST)
**Posted:** 09:30 IST

- **Yesterday:** Finished the booking lookup API for AWC-01 and ran its unit tests.
- **Today:** I will check the payment sandbox error and prepare a test stub if the team agrees it is suitable for continuing UI tests.
- **Impediment:** The payment provider sandbox is unavailable (IMP-AWC-01). I have shared the error details with the Scrum Master.

### Priya – QA (IST)
**Posted:** 09:45 IST

- **Yesterday:** Tested the seat map for AWC-02 and the declaration step for AWC-05.
- **Today:** I will test the boarding-pass QR code and PDF output for AWC-04.
- **Impediment:** I cannot complete the real payment upgrade test until the sandbox is available. I can continue testing the other stories.

### Liam – Frontend (GMT)
**Posted:** 09:15 GMT

- **Yesterday:** Connected the seat selection screen to the seat availability response for AWC-02.
- **Today:** I will finish the email confirmation screen for AWC-06 and prepare the review demonstration.
- **Impediment:** I need the agreed test-stub address from Aarav before I can test the upgrade error message.

## How the team will handle hand-offs

Aarav will post the test-stub details in the shared channel when they are ready. Liam can then continue the UI checks. Priya will keep the payment integration test marked as blocked until the real sandbox is available. The team will use the same written thread so that both time zones can see the latest update.

## Async stand-up compared with a live stand-up

| Point | Written asynchronous stand-up | Live stand-up |
|---|---|---|
| Time zones | Members can post during their own working hours. | Finding one time may force someone to join very early or late. |
| Record | Updates and blockers stay in the channel. | Notes may be needed to keep a record. |
| Discussion | Questions may take longer because replies are not immediate. | The team can discuss a blocker straight away. |
| Best use | Useful for distributed teams with little working-hour overlap. | Useful when the team can meet at a reasonable shared time. |

An async stand-up should still help the team coordinate work. It should not become a long status report. Team members should read the updates and follow up on blockers.
