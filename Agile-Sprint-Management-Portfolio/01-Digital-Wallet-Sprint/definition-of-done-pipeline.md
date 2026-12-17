# Definition of Done and Build Pipeline – Set 1: Digital Wallet

The Definition of Done (DoD) is the team's shared checklist for deciding whether a story is complete. The pipeline helps check some of these items automatically.

| Pipeline step | What the team does | Related Definition of Done check |
|---|---|---|
| **Build** | The pipeline compiles/packages the application and checks that the code has no build errors. | The application builds successfully. |
| **Test** | Run unit tests and API/integration tests for top-ups, transfers, balances and refunds. | Tests pass and important wallet flows work as expected. |
| **Review** | A teammate reviews the change. QA checks the story against its acceptance criteria in the test environment. | Code has been reviewed and acceptance criteria are met. |
| **Merge** | After required checks and approval pass, merge the change into the shared main branch. Run a basic smoke test after deployment. | The change is integrated and does not break the existing application. |

A failed build or test should be fixed before merge. Automation does not replace review or teamwork; it makes repeated checks happen consistently. The team should agree its exact DoD before the sprint and apply it to every story.
