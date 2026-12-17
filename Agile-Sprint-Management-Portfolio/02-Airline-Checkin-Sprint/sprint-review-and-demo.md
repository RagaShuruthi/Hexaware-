# Sprint Review Agenda and Demo Script – Set 2: Airline Web Check-in

## Sprint Review agenda (45 minutes)

| Time | Activity | Who |
|---:|---|---|
| 5 minutes | Welcome, explain the Sprint Goal and recap the work completed | Product Owner |
| 20 minutes | Demonstrate completed stories against their acceptance criteria | Developers |
| 10 minutes | Collect questions and feedback from airline operations and customer support | Everyone |
| 10 minutes | Review backlog changes, the payment sandbox issue and possible next-sprint work | Product Owner and Developers |

## Demonstration script against acceptance criteria

The examples below are sample acceptance checks. Use the actual test environment and test records when presenting.

### AWC-01 – Retrieve booking
- Enter a valid PNR and matching last name.
- **Expected:** The correct booking and passenger details are displayed.
- Enter an invalid PNR.
- **Expected:** A clear “Booking not found” message appears and the user can try again.

### AWC-02 – Choose a seat
- Open the seat map for a test booking.
- Select an available standard seat.
- **Expected:** The selected seat is shown as assigned.
- Try to select an occupied seat.
- **Expected:** The occupied seat cannot be selected.

### AWC-03 – Pay for a seat upgrade
- Show the upgrade options and the payment step.
- If the sandbox is still unavailable, show only the agreed mock/test flow and explain that live sandbox verification is blocked.
- **Expected when the real integration is available:** A successful payment confirms the upgrade; a declined or failed payment shows an error and does not assign the paid seat.

### AWC-04 – Generate a boarding pass
- Complete the required check-in steps for a test booking.
- **Expected:** A boarding pass is generated with the correct passenger and flight details and a readable QR code.

### AWC-05 – Confirm check-in
- Try to continue without completing the required declaration.
- **Expected:** The user is asked to complete it.
- Complete the declaration and continue.
- **Expected:** Check-in proceeds.

### AWC-06 – Email boarding pass
- Request an email copy using a test email address.
- **Expected:** A confirmation message appears and the test inbox receives the boarding pass.

At the end of the review, record stakeholder feedback and any new backlog items. The review is a working session, not just a presentation.
