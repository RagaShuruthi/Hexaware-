# Set 2 – Insurance Claims Portal

**Business Scenario:** An insurer is building a self-service portal where customers lodge claims, upload documents and track settlement status.

---

## 1. Product Vision & Waterfall-vs-Agile Comparison

### Product Vision Statement
> **For** policyholders who have experienced an insured loss or medical event  
> **Who** need a fast, transparent, and stress-free way to submit and monitor their insurance claims,  
> **The** *ClaimEase* Self-Service Insurance Claims Portal  
> **Is a** secure web and mobile portal  
> **That** enables customers to lodge claims in minutes, upload supporting documents, track real-time review stages, and receive instant settlement notifications.  
> **Unlike** traditional phone-and-email claim processes with opaque wait times,  
> **Our product** puts real-time claim visibility and guided document submission directly in the customer's hands.

### Waterfall vs. Agile Comparison (Why Agile Suits This Programme)

| Dimension | Waterfall | Agile (Scrum) |
|---|---|---|
| **Requirements** | Fixed upfront in a massive BRD; costly to change once coding starts. | Evolving Product Backlog; regulatory or UX changes are reprioritised between Sprints. |
| **Delivery & Feedback** | Working portal delivered only at the end (6–12 months); late discovery of usability issues. | Potentially releasable increments every 2 weeks; policyholders & claims adjusters validate early. |
| **Risk Management** | High integration risk (e.g., core policy DB, OCR/virus scanning, payment gateway) discovered late. | High-risk integrations tackled in early Sprints via thin vertical slices. |

**Why Agile Suits This Programme:** Insurance claims involve changing compliance rules, diverse claim types (auto, health, property), and complex third-party integrations (policy verification, document scanning, bank payouts). Delivering in 2-week Sprints lets the insurer launch **Claim Registration** and **Document Upload** early, gather real customer feedback on form usability, and adapt **Claim Tracking** and **Settlement Notifications** without costly rework.

---

## 2. Four Epics & 13 User Stories

### Epics
1. **Claim Registration**
2. **Document Upload**
3. **Claim Tracking**
4. **Settlement Notifications**

### Initial User Stories (13 Stories)

| ID | Epic | User Story |
|---|---|---|
| **US-01** | Claim Registration | As a **policyholder**, I want to **log in and select my active policy**, so that **my claim is automatically linked to the right coverage**. |
| **US-02** | Claim Registration | As a **policyholder**, I want to **enter incident details (date, type, description, estimated amount) and submit a claim**, so that **my claim is officially registered**. |
| **US-03** | Claim Registration | As a **policyholder**, I want to **save an incomplete claim as a draft and resume it later**, so that **I do not lose my progress if I need to gather more details**. |
| **US-04** | Claim Registration | As a **policyholder**, I want to **receive a unique Claim Reference Number immediately upon submission**, so that **I can quote it in future communications**. |
| **US-05** | Document Upload | As a **policyholder**, I want to **upload supporting documents (PDF, JPG, PNG) and tag each file by type (e.g., Invoice, Police Report, ID)**, so that **adjusters can review complete evidence**. |
| **US-06** | Document Upload | As a **policyholder**, I want to **preview, replace, or delete uploaded files before finalising**, so that **I only submit clear and accurate documents**. |
| **US-07** | Document Upload | As a **claims adjuster**, I want **uploaded documents to be automatically virus-scanned and compressed**, so that **the portal stays secure and loads quickly**. |
| **US-08** | Claim Tracking | As a **policyholder**, I want to **view a visual status timeline (`Submitted`, `Under Review`, `Additional Info Needed`, `Approved`, `Settled`)**, so that **I know the exact stage of my claim**. |
| **US-09** | Claim Tracking | As a **policyholder**, I want to **see the assigned adjuster's notes or requests for missing documents**, so that **I can respond quickly and avoid delays**. |
| **US-10** | Claim Tracking | As a **policyholder**, I want to **filter and search my past and active claims by date or status**, so that **I can easily find a specific claim**. |
| **US-11** | Settlement Notifications | As a **policyholder**, I want to **receive email, SMS, and in-app push notifications when my claim status changes or is settled, along with a downloadable settlement breakdown PDF**, so that **I am informed of the payout**. |
| **US-12** | Settlement Notifications | As a **policyholder**, I want to **configure my notification preferences (Email, SMS, or both)**, so that **I receive updates through my preferred channel**. |
| **US-13** | Settlement Notifications | As a **policyholder**, I want to **view the approved payout amount, deductibles applied, and expected bank transfer date**, so that **I understand how my settlement was calculated**. |

---

## 3. INVEST Review & Vertical Splitting

### INVEST Review Summary
All stories pass **Independent, Negotiable, Valuable, Estimable, Small, Testable** except **US-11**, which is **too large (not Small / Estimable)** because it bundles three separate notification channels (Email, SMS, Push) *plus* PDF generation into a single story.

### Vertical Split (Not by Technical Layer!)
Instead of splitting horizontally by technical layer (e.g., "Build Notification DB", "Build Email Backend", "Build UI"), we split **US-11 vertically** so each slice delivers end-to-end user value:

- **US-11A (Vertical Slice 1 – Email Status Alert):** *As a policyholder, I want to receive an automated email notification whenever my claim status changes or is settled, so that I am promptly informed.*
- **US-11B (Vertical Slice 2 – SMS & Settlement PDF):** *As a policyholder, I want to receive an SMS alert when my claim is settled with a link to download my settlement breakdown PDF, so that I have instant confirmation and a formal record.*

*(After splitting US-11 into US-11A and US-11B, the backlog now has **14 user stories**.)*

---

## 4. Acceptance Criteria (Given / When / Then) – Claim Registration Stories

### US-01: Select Active Policy
- **Given** the policyholder is authenticated on the portal  
- **When** the policyholder navigates to `"Lodge a New Claim"`  
- **Then** all active policies linked to their account are displayed with Policy Number, Coverage Type, and Expiry Date, while expired policies are marked `"Inactive – Not Eligible"`.

### US-02: Enter Incident Details & Submit Claim *(Includes Validation Failure Scenario)*
- **Scenario 1 (Positive – Valid Submission):**
  - **Given** the policyholder has selected an active policy  
  - **When** they fill in Incident Date (within policy period), Incident Type, Description (≥ 20 characters), and Estimated Amount (> \$0) and click `"Submit Claim"`  
  - **Then** the claim is saved with status `Submitted` and the confirmation screen is shown.
- **Scenario 2 (Negative – Validation Failure):**
  - **Given** the policyholder enters an Incident Date that is in the future **or** leaves the Description blank  
  - **When** they click `"Submit Claim"`  
  - **Then** submission is blocked, inline red error messages appear next to the invalid fields (`"Incident date cannot be in the future"` / `"Please provide a description of at least 20 characters"`), and no claim record is created.

### US-03: Save & Resume Draft Claim
- **Given** the policyholder has partially filled out a claim form  
- **When** they click `"Save as Draft"` and log back in later  
- **Then** the draft appears under `"My Draft Claims"` with all previously entered fields pre-populated.

### US-04: Unique Claim Reference Number
- **Given** the policyholder successfully submits a valid claim  
- **When** the system persists the claim record  
- **Then** a unique reference number (e.g., `CLM-2026-004821`) is generated, displayed on screen, and sent to the policyholder's registered email.

---

## 5. Planning Poker Estimation, Outlier Discussion & Total Backlog Size

### Planning Poker Estimates (Fibonacci: 1, 2, 3, 5, 8, 13)

| ID | Epic | User Story Summary | Story Points |
|---|---|---|---|
| **US-01** | Claim Registration | Log in & select active policy | **3** |
| **US-02** | Claim Registration | Enter incident details & submit claim | **5** |
| **US-03** | Claim Registration | Save & resume draft claim | **3** |
| **US-04** | Claim Registration | Generate unique Claim Reference Number | **1** |
| **US-05** | Document Upload | Upload & tag supporting documents | **5** |
| **US-06** | Document Upload | Preview, replace, or delete uploaded files | **3** |
| **US-07** | Document Upload | Auto virus-scan & compress uploaded files | **8** *(Outlier)* |
| **US-08** | Claim Tracking | Visual claim status timeline | **3** |
| **US-09** | Claim Tracking | View adjuster notes & document requests | **3** |
| **US-10** | Claim Tracking | Filter & search past/active claims | **2** |
| **US-11A** | Settlement Notifications | Automated email status alert (split) | **3** |
| **US-11B** | Settlement Notifications | SMS alert & settlement breakdown PDF (split) | **5** |
| **US-12** | Settlement Notifications | Configure notification preferences | **2** |
| **US-13** | Settlement Notifications | View payout, deductibles & transfer date | **3** |
| **Total** | **4 Epics** | **14 User Stories** | **49 Story Points** |

### Outlier Discussion Record (US-07)
- **Initial Votes for US-07:** Backend Dev voted **13**, Frontend Dev voted **3**, QA voted **8**.
- **Discussion:** Frontend Dev assumed it was just a file-upload spinner, whereas Backend Dev highlighted the need to integrate an external ClamAV / cloud antivirus scanning webhook, handle quarantine states for infected files, and implement asynchronous image/PDF compression without timing out.
- **Consensus:** After clarifying that the cloud security team already provides a reusable scanning API, the team agreed on **8 Story Points** (still the highest-complexity story in the backlog, requiring careful async error handling).

---

## 6. JIRA Board Setup & Definition of Done (DoD)

- **Board Columns (Story States):** `To Do` → `In Progress` → `In Review` → `Done`
- **Definition of Done (DoD) attached to Board / Project:**
  1. Code peer-reviewed and merged to `main` with CI build passing.
  2. Unit & API integration tests passing (≥ 80% coverage).
  3. All `Given / When / Then` acceptance criteria (including validation failures) verified by QA.
  4. Security & input-validation checks passed (no PII exposed in logs).
  5. Zero open Critical/High bugs.
  6. Accepted by Product Owner.

---

## 7. Deliverable: One-Page Note on Roles, Events, and Artifacts Used

### Scrum Roles
- **Product Owner:** Represents policyholders and the claims operations team; owns the Product Backlog, sets priorities (e.g., placing Claim Registration & Document Upload in Sprint 1), and accepts completed Increments.
- **Scrum Master:** Facilitates Scrum events, coaches the team on vertical story splitting and INVEST, and removes blockers such as delayed core-insurance API access or security-scan credentials.
- **Developers:** Cross-functional team (UI/UX, Frontend, Backend, QA) self-organising to turn backlog items into tested, potentially shippable Increments each Sprint.

### Scrum Events (2-Week Sprint Cadence)
- **Sprint Planning:** Team selects top-priority stories from the Product Backlog (e.g., ~20–25 points capacity), defines the Sprint Goal, and breaks stories into tasks.
- **Daily Scrum (15 min):** Developers inspect progress toward the Sprint Goal and surface blockers (e.g., antivirus API latency).
- **Sprint Review:** Team demonstrates working portal features (e.g., live Claim Registration) to claims managers and stakeholders to gather feedback.
- **Sprint Retrospective:** Team reflects on what went well, what slowed them down, and commits to one process improvement for the next Sprint.

### Scrum Artifacts
- **Product Backlog:** Ordered, living list of the 4 Epics and 14 estimated User Stories, continuously refined by the PO and team.
- **Sprint Backlog:** The subset of stories selected for the current Sprint plus the team's plan for delivering them.
- **Increment:** The working, tested, DoD-compliant software produced at the end of each Sprint (e.g., an end-to-end Claim Registration flow ready for UAT).
