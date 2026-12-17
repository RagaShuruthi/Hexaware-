# Impediment Log – Set 2: Airline Web Check-in

## Blocked dependency

| Field | Details |
|---|---|
| Impediment ID | IMP-AWC-01 |
| Description | The payment-gateway sandbox required for AWC-03 (paid seat upgrade) is unavailable. |
| Impact | The team cannot complete real payment integration testing or confirm the full upgrade flow against the sandbox. This puts the AWC-03 acceptance criteria and part of the Sprint Goal at risk. |
| Owner | Scrum Master, with the backend developer supporting the technical investigation |
| Escalation path | First check internal credentials/network access; then contact the payment provider's sandbox support; if the issue continues, escalate to the provider account contact and inform the Product Owner. |
| Expected resolution | Ask the provider for an update within the same working day. If it is not restored by the agreed checkpoint, continue permitted work using a test stub and agree with the Product Owner what can be demonstrated safely. |

## How the Scrum Master helps remove it

1. Ask the developer to confirm whether the issue is caused by local credentials or a provider outage.
2. Contact the payment provider and record the support ticket number and next update time.
3. Help the team use a clearly labelled mock response for UI and non-production testing, if this is safe and agreed.
4. Make sure nobody describes a mock payment as a successful live payment integration.
5. Tell the Product Owner about the impact and help the Product Owner and Developers discuss whether the story can still meet its acceptance criteria in this sprint.
6. Keep the impediment visible until the sandbox is restored or the team has agreed on the remaining work.

The Scrum Master helps the team address the blocker. The Scrum Master does not promise that an external vendor will fix it by a particular time.
