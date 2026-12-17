# Scope Change, Blocked Stand-up and Automation – Set 3: E-Learning Platform

## 1. Day 6 change impact

The sprint is on Day 6 of a 10-day sprint. The Product Owner requests **EL-06 – Download a course completion certificate**. For this example, the new story is estimated at 5 points.

At this point, EL-01 and EL-02 are Done, EL-03 is 80% complete, EL-04 is in progress and EL-05 has not started.

### What can be swapped out?
EL-05 (course catalogue filters, 4 points) is the clearest candidate to move back to the Product Backlog because it has not started and is lower priority than the current Sprint Goal work.

### What should wait?
The full EL-06 story is estimated at 5 points, while the remaining sprint time is only four days. The team should not simply add it on top of the existing work. A 4-point story cannot be exchanged for a 5-point story as if the effort were equal. The Product Owner and Developers should discuss the actual remaining work and risks.

For this example, the team keeps the Sprint Goal as the priority and places the full certificate-download story at the top of the Product Backlog for the next sprint. If the Product Owner needs something for the launch sooner, the team can discuss a smaller certificate option, estimate it separately and only take it into the sprint if the Developers believe it is feasible without putting the Sprint Goal at risk.

### How the Sprint Goal is protected
- Do not lower the Definition of Done to squeeze in the new request.
- Finish and test the work that supports the current Sprint Goal.
- Make the scope discussion with the Product Owner and Developers transparent.
- Keep the certificate feature in the Product Backlog if it cannot be completed properly in this sprint.

## 2. Stand-up statement for a blocked developer

**Developer update**

- **Yesterday:** I completed the progress-bar layout for EL-03 on the learner dashboard.
- **Today:** I planned to connect the screen to the progress summary API and test the returned completion percentage.
- **Impediment:** The backend API contract has not been shared, so I do not know the response fields to use.

**Scrum Master's follow-up**

The Scrum Master will contact the backend developer and Product Owner after the stand-up and arrange a short discussion to agree the response fields. The backend developer should add the agreed example response to the team's shared documentation. The frontend developer can then continue using the agreed contract. The Scrum Master will check that the blocker is cleared and keep it visible until then.

## 3. How automation supports the Definition of Done

Automation helps the team check the same quality requirements every time code is changed.

- **Unit tests:** Check individual functions, such as quiz scoring and course progress calculations.
- **Linting:** Finds common code-style problems and simple mistakes before the change is reviewed.
- **Build pipeline:** Runs the build and tests when code is pushed or a pull request is opened. If a required check fails, the team fixes it before merging.

These checks support the Definition of Done, but they do not replace acceptance-criteria testing, code review or the team's responsibility to deliver a working increment.
