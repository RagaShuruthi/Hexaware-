# Sprint Plan and Backlog Refinement – Set 2: Airline Web Check-in

## 1. Team capacity

- Team members: 6
- Working days: 8
- Focus factor: 70% (0.70)

Available capacity = 6 × 8 × 0.70 = **33.6 focused person-days**.

If the team uses 6 productive working hours per focused person-day, this is 33.6 × 6 = **201.6 focused hours**.

**Story-point commitment:** Person-days or hours cannot be converted into story points using the information in the question alone. Story points are relative estimates. No previous velocity is supplied for this airline team. For this example sprint, the team selects stories worth **27 points** after discussing the work and its dependencies. This is an example planning choice, not a mathematical conversion from 33.6 person-days.

## 2. Sprint Goal

**Sprint Goal:** Allow a passenger to retrieve a booking, complete the check-in steps, choose an available seat and receive a digital boarding pass.

## 3. Selected stories and Definition of Ready

The question does not include the actual airline backlog, so these are example stories for completing the simulation.

| ID | Story | Points | Definition of Ready check |
|---|---|---:|---|
| AWC-01 | Retrieve a booking using PNR and last name | 3 | Acceptance criteria written; booking API available; test PNRs prepared; estimated |
| AWC-02 | Choose an available standard seat from a seat map | 5 | Screen design agreed; seat availability rules clear; API dependency identified; estimated |
| AWC-03 | Pay for a paid seat upgrade | 8 | Payment flow and failure cases described; sandbox details checked at planning; test scenarios ready; estimated |
| AWC-04 | Generate a mobile boarding pass | 5 | Boarding-pass fields and QR requirements agreed; sample booking data ready; estimated |
| AWC-05 | Confirm check-in after the required declaration | 3 | Declaration text approved; acceptance criteria clear; estimated |
| AWC-06 | Email the boarding pass to the passenger | 3 | Email template approved; test inbox available; estimated |
| **Total** | | **27** | |

A story is considered Ready when the team understands the user need, has clear acceptance criteria, knows important dependencies, and can estimate the work. The payment sandbox was available at planning in this example; its later outage is recorded as a new impediment.

## 4. Backlog refinement for the next sprint: top five stories

| ID | Candidate story | First estimate | Refinement result |
|---|---|---:|---|
| AWC-07 | Check in several passengers on one booking | 5 | Keep as one story; acceptance criteria clarified |
| AWC-08 | Buy baggage, lounge and priority services | 13 | Too large; split into two smaller stories |
| AWC-09 | Verify passport and visa details | 8 | Keep; test-data dependency recorded |
| AWC-10 | Receive an SMS when the boarding gate changes | 3 | Keep; message and trigger clarified |
| AWC-11 | Cancel check-in online | 5 | Keep; refund and cutoff rules need confirmation |

### Split and re-estimate AWC-08

The original 13-point story combines different services. The team split it into smaller pieces that can be developed and tested separately.

| New ID | Story after split | Estimate |
|---|---|---:|
| AWC-08A | As a passenger, I want to add and pay for extra checked baggage during check-in. | 5 points |
| AWC-08B | As a passenger, I want to buy lounge access or priority boarding during check-in. | 5 points |

The two new estimates total 10 points. The team should check the acceptance criteria and dependencies again before committing either story to a future sprint.
