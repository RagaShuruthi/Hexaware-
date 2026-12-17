# Sprint Backlog – Set 1: Digital Wallet

## 1. Average velocity and Sprint Goal

Previous sprint velocities were 21, 24 and 23 story points.

Average velocity = (21 + 24 + 23) / 3 = 68 / 3 = **22.67 points**.

The team will plan around **23 points**. This is a planning guide, not a promise that exactly 23 points will always be completed.

**Sprint Goal:** By the end of this 10-day sprint, a wallet user can add money, send money to another wallet user, see an updated balance and transaction history, and receive transaction alerts.

## 2. Selected backlog

The assignment question does not include a separate story backlog. The following is the example backlog used for this simulation.

| ID | User story | Priority | Points | Day 4 status |
|---|---|---:|---:|---|
| DW-01 | Add money to wallet using UPI or debit card | High | 5 | Done |
| DW-02 | Send money to another wallet user using a phone number | High | 5 | In progress |
| DW-03 | View wallet balance and transaction history | High | 3 | Done |
| DW-04 | Receive an alert after a debit or credit | Medium | 5 | In progress |
| DW-05 | Download a monthly wallet statement as PDF | Low | 5 | To do |
| **Total** | | | **23** | |

## 3. Break down three stories into tasks

### DW-01 – Add money to wallet (5 points)

| Task | Owner | Estimate | Board status |
|---|---|---:|---|
| Design the top-up screen | Developer 1 – Frontend | 4 hours | Done |
| Create top-up API and validation | Developer 2 – Backend | 6 hours | Done |
| Connect payment gateway callback | Developer 3 – Backend | 6 hours | Done |
| Test successful and failed top-ups | Developer 4 – QA | 4 hours | Done |
| **Total** | | **20 hours** | **Done** |

### DW-02 – Send money to another user (5 points)

| Task | Owner | Estimate | Board status |
|---|---|---:|---|
| Create recipient search and transfer form | Developer 1 – Frontend | 5 hours | Done |
| Add debit and credit ledger operation | Developer 2 – Backend | 8 hours | In progress |
| Check insufficient balance and duplicate request cases | Developer 4 – QA | 4 hours | To do |
| Review transfer error messages | Developer 5 – Developer | 2 hours | To do |
| **Total** | | **19 hours** | **In progress** |

### DW-04 – Transaction alerts (5 points)

| Task | Owner | Estimate | Board status |
|---|---|---:|---|
| Create notification event handler | Developer 3 – Backend | 5 hours | In progress |
| Connect SMS/push notification service | Developer 5 – Developer | 5 hours | To do |
| Test debit and credit alerts | Developer 4 – QA | 3 hours | To do |
| **Total** | | **13 hours** | **In progress** |

The estimates are task hours. Story points are separate estimates of story size and are not calculated by adding task hours.

## 4. Day 4 request: refund-to-wallet

The business has requested a new feature: **DW-06 – Credit an approved refund directly to the customer's wallet (5 points).**

| Decision | Story | Reason |
|---|---|---|
| Add | DW-06 – Refund to wallet (5 points) | New business request; useful to customers |
| Move out of this sprint | DW-05 – Download monthly PDF statement (5 points) | Lowest priority and still To Do |
| Keep | DW-01, DW-02, DW-03 and DW-04 | These support the current Sprint Goal |

After the change, the sprint scope remains 23 points: 5 + 5 + 3 + 5 + 5 = **23 points**.

**Who decides?** The Product Owner discusses the change with the Developers and agrees what can be exchanged without putting the Sprint Goal at risk. The Product Owner is responsible for Product Backlog ordering. The Developers decide how much work they can take on and how to do it. The Scrum Master helps the discussion and removes process obstacles; the Scrum Master does not independently choose the product scope.

## 5. Sprint board after the change

| Story | Points | Board status |
|---|---:|---|
| DW-01 – Add money | 5 | Done |
| DW-02 – Send money | 5 | In progress |
| DW-03 – Balance and history | 3 | Done |
| DW-04 – Transaction alerts | 5 | In progress |
| DW-06 – Refund to wallet | 5 | To do |
| DW-05 – PDF statement | 5 | Moved to Product Backlog |
| **Sprint scope** | **23** | |
