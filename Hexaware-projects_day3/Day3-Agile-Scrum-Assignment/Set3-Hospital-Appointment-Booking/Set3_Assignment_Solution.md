# Set 3 – Hospital Appointment Booking Application

**Business Scenario:** A hospital group wants a mobile application for booking, rescheduling and cancelling doctor appointments, with reminder notifications.

---

## 1. Vision Statement & Stakeholder Mapping

### Product Vision Statement
> **For** patients and outpatient clinics across our hospital group  
> **Who** struggle with long phone queues, missed appointments, and manual schedule updates,  
> **The** *CareSlot* Hospital Appointment Mobile App  
> **Is a** self-service mobile healthcare scheduling platform  
> **That** lets patients book, reschedule, and cancel doctor appointments in seconds, receive automated reminders, and lets doctors manage their availability in real time.  
> **Unlike** legacy call-centre booking systems with delayed confirmations,  
> **Our product** synchronises directly with hospital clinic schedules to prevent double-bookings and reduce no-shows.

### Stakeholders Mapped to Scrum Roles

| Stakeholder | Scrum Role Mapping | Rationale |
|---|---|---|
| **Hospital Operations / Outpatient Director** | **Product Owner** | Owns business priorities (e.g., reducing no-shows, clinic utilisation) and maximises product value. |
| **Agile Coach / Delivery Lead** | **Scrum Master** | Facilitates Scrum ceremonies, coaches the team, and removes organisational blockers (e.g., EHR/HIS integration approvals). |
| **Mobile Engineers, Backend Devs, UI/UX Designer, QA Engineers** | **Developers** | Cross-functional team responsible for building, testing, and releasing the mobile app and APIs. |
| **Patients (Outpatients & Caregivers)** | **Customer** | End users booking, rescheduling, and cancelling appointments and receiving reminders. |
| **Doctors & Clinic Receptionists** | **Customer** *(Internal Users)* | End users of the Doctor Schedule Management features who consume the app's output. |

---

## 2. Four Epics & 12 User Stories

### Epics
1. **Booking**
2. **Rescheduling and Cancellation**
3. **Reminders**
4. **Doctor Schedule Management**

### Initial 12 User Stories

| ID | Epic | User Story |
|---|---|---|
| **US-01** | Booking | As a **patient**, I want to **search for doctors by specialty, hospital branch, or name**, so that **I can find the right specialist near me**. |
| **US-02** | Booking | As a **patient**, I want to **view a doctor's available date and time slots and book an appointment**, so that **I can confirm a consultation at a convenient time**. |
| **US-03** | Booking | As a **patient**, I want to **receive an instant booking confirmation with appointment ID, clinic room, and doctor details**, so that **I have all details for my visit**. |
| **US-04** | Rescheduling & Cancellation | As a **patient**, I want to **reschedule an upcoming appointment to a new available slot**, so that **I can adjust my visit if my plans change**. |
| **US-05** | Rescheduling & Cancellation | As a **patient**, I want to **cancel an upcoming appointment**, so that **the slot is freed up for another patient**. |
| **US-06** | Rescheduling & Cancellation | As a **patient**, I want to **reschedule or cancel my appointment only after the Reminders system confirms my SMS alert**, so that **I don't miss my appointment**. |
| **US-07** | Reminders | As a **patient**, I want to **receive an automated push/SMS reminder 24 hours and 2 hours before my appointment**, so that **I remember to attend on time**. |
| **US-08** | Reminders | As a **patient**, I want to **tap "Confirm" or "Cancel" directly from my reminder notification**, so that **the clinic knows whether I am attending**. |
| **US-09** | Reminders | As a **patient**, I want to **manage my reminder preferences (Push, SMS, or Email)**, so that **I am notified in the way I prefer**. |
| **US-10** | Doctor Schedule Management | As a **doctor**, I want to **publish my weekly consultation hours and slot duration (e.g., 15 mins)**, so that **patients can only book when I am available**. |
| **US-11** | Doctor Schedule Management | As a **doctor**, I want to **block off leave days or emergency unavailability**, so that **no new appointments are booked during my absence**. |
| **US-12** | Doctor Schedule Management | As a **clinic receptionist**, I want to **view a doctor's daily appointment list in a clean and fast interface**, so that **patient check-in runs smoothly**. |

---

## 3. INVEST Review & Rewrites (Fixing Non-Independent / Non-Testable Stories)

### INVEST Review Findings
- **US-06** fails **Independent (I)**: It artificially couples Rescheduling/Cancellation to the Reminders subsystem ("only after the Reminders system confirms my SMS alert").
- **US-12** fails **Testable (T)**: "clean and fast interface" is subjective and cannot be objectively verified by QA.

### Rewritten Stories
1. **US-06 (Rewritten for Independence & Clarity):**
   - *As a **patient**, I want to **view a clear cancellation/rescheduling policy (e.g., free changes up to 4 hours before the visit) before confirming a change**, so that **I understand any late-cancellation rules independently of reminders**.*
2. **US-12 (Rewritten for Testability):**
   - *As a **clinic receptionist**, I want to **view a doctor's daily appointment list sorted chronologically with patient name, booking ID, and check-in status loading within 2 seconds**, so that **patient check-in runs smoothly**.*

---

## 4. Acceptance Criteria (Given / When / Then) – Booking & Cancellation Stories

### Booking Stories

#### US-01: Search Doctors
- **Given** the patient is on the `"Find a Doctor"` screen  
- **When** they select Specialty = `"Cardiology"` and Branch = `"City Main Hospital"`  
- **Then** the app displays a list of matching cardiologists at that branch with their photo, qualification, and next available slot date.

#### US-02: Book Appointment *(Includes `'slot already taken'` case)*
- **Scenario 1 (Positive – Successful Booking):**
  - **Given** Dr. Rao has an available slot on `2026-10-20 at 10:30 AM`  
  - **When** the patient selects that slot and taps `"Confirm Booking"`  
  - **Then** the slot is locked, an appointment record is created with status `Booked`, and the confirmation screen is displayed.
- **Scenario 2 (Negative – `'Slot Already Taken'`):**
  - **Given** the patient is viewing `2026-10-20 at 10:30 AM` as available, **and** another patient books that exact slot milliseconds earlier  
  - **When** the first patient taps `"Confirm Booking"`  
  - **Then** the backend rejects the double-booking, no duplicate appointment is created, the UI displays `"Sorry, this slot was just taken. Please choose another available time."`, and the slot list refreshes automatically.

#### US-03: Instant Booking Confirmation
- **Given** the patient's booking succeeds  
- **When** the confirmation screen loads  
- **Then** it displays the unique Appointment ID, Doctor Name, Branch, Room/Floor, Date & Time, and an `"Add to Calendar"` button.

### Cancellation & Rescheduling Stories

#### US-04: Reschedule Appointment
- **Given** the patient has a `Booked` appointment more than 4 hours in the future  
- **When** they tap `"Reschedule"`, select a new available slot, and confirm  
- **Then** the old slot is released back to the pool, the appointment updates to the new date/time, and a confirmation notification is sent.

#### US-05: Cancel Appointment
- **Given** the patient has a `Booked` appointment  
- **When** they tap `"Cancel Appointment"`, select a reason, and confirm cancellation  
- **Then** the appointment status changes to `Cancelled`, the slot immediately becomes available for other patients, and a cancellation confirmation is shown.

#### US-06 (Rewritten): Policy Notice Before Change
- **Given** the patient taps `"Reschedule"` or `"Cancel"` on an existing appointment  
- **When** the confirmation modal opens  
- **Then** the hospital's change/cancellation policy (e.g., `"Free cancellation up to 4 hours prior"`) is displayed before the final confirm button.

---

## 5. Prioritisation (Business Value vs. Effort), Planning Poker & Story Points vs. Hours

### Business Value vs. Effort Matrix + Planning Poker Estimates

| ID | Epic | User Story Summary | Business Value | Effort | Priority Rank | Story Points |
|---|---|---|---|---|---|---|
| **US-10** | Doctor Schedule | Publish weekly consultation hours & slot duration | High | Low-Med | **P1 (Must)** | **3** |
| **US-01** | Booking | Search doctors by specialty/branch | High | Low | **P1 (Must)** | **2** |
| **US-02** | Booking | View slots & book appointment (with concurrency lock) | High | Medium | **P1 (Must)** | **5** |
| **US-03** | Booking | Instant booking confirmation screen | High | Low | **P1 (Must)** | **2** |
| **US-05** | Resched/Cancel | Cancel appointment & release slot | High | Low | **P1 (Must)** | **2** |
| **US-04** | Resched/Cancel | Reschedule appointment to new slot | High | Medium | **P2 (Should)** | **3** |
| **US-11** | Doctor Schedule | Block leave days / emergency unavailability | High | Medium | **P2 (Should)** | **3** |
| **US-07** | Reminders | Automated 24h & 2h push/SMS reminders | High | High | **P2 (Should)** | **5** |
| **US-12** | Doctor Schedule | Receptionist daily appointment list (<2s load) | Medium | Low | **P2 (Should)** | **2** |
| **US-06** | Resched/Cancel | Display cancellation policy before change | Medium | Low | **P3 (Could)** | **1** |
| **US-08** | Reminders | Confirm/Cancel directly from reminder | Medium | Medium | **P3 (Could)** | **3** |
| **US-09** | Reminders | Manage reminder channel preferences | Low | Low | **P3 (Could)** | **2** |
| **Total** | **4 Epics** | **12 User Stories** | | | | **33 Story Points** |

### How a Story Point Differs from an Hour
- **Story Points** measure **relative size**—combining **complexity, effort, and uncertainty/risk**—compared against a baseline reference story (e.g., US-01 = 2 points). A senior developer and a junior developer will agree that US-02 (5 pts) is roughly 2.5× larger than US-01 (2 pts), even if they take different numbers of hours to code it.
- **Hours** measure **absolute elapsed time**, which varies by individual skill, interruptions, meetings, and unforeseen debugging. Estimating in hours creates false precision and encourages padding, whereas Story Points enable stable Sprint velocity forecasting across the whole team.

---

## 6. JIRA Backlog & DoR / DoD Checklists (6+ Items Each)

### Definition of Ready (DoR) – 6 Checklist Items
1. Story is written in `As a / I want / so that` format with a clear user persona.
2. Story passes **INVEST** (independent, negotiable, valuable, estimable, small, testable).
3. `Given / When / Then` acceptance criteria are written, including negative/edge cases (e.g., slot already taken).
4. Story is estimated in Fibonacci Story Points by the whole team via Planning Poker.
5. UI wireframes/mockups and API contracts (e.g., Hospital Information System endpoints) are attached or available.
6. Story is prioritised by the Product Owner in the Product Backlog.

### Definition of Done (DoD) – 6 Checklist Items
1. Code is complete, peer-reviewed, and merged into `main` with a green CI build.
2. Unit tests and API/UI automated tests pass with ≥ 80% coverage on new code.
3. All `Given / When / Then` acceptance criteria are verified by QA on a staging device (iOS & Android).
4. Performance & concurrency checks pass (e.g., double-booking prevention verified; lists load < 2s).
5. Zero open Severity-1 or Severity-2 defects remain.
6. Product Owner has reviewed and accepted the story.
