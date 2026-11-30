# ClubEvents — Simulated Execution Record

**Status: EDUCATIONAL SIMULATION — NOT REAL EXECUTION EVIDENCE**

This document provides a coherent sample of how the team could record the project lifecycle for rehearsal and planning. The dates, client comments, meeting notes, test outcomes, and acceptance statements below are fictional examples. Replace them with actual evidence if the team performs the work.

## Simulated schedule
| Activity | Example date | Simulated outcome |
|---|---|---|
| Team kickoff and charter | 2 November 2026 | Roles and working agreement drafted |
| Sprint 1 planning | 4 November 2026 | US01, US02 (partial), US03 selected |
| Sprint 1 review | 11 November 2026 | Authentication and event discovery demonstrated |
| Sprint 2 planning | 12 November 2026 | Registration, attendee list, Turbo update selected |
| Client review / change discussion | 18 November 2026 | Proposed registration-closure request discussed |
| Sprint 2 review | 25 November 2026 | Main workflows demonstrated in the simulated walkthrough |
| Final presentation rehearsal | 29 November 2026 | Ten-minute presentation rehearsed |

## Simulated Sprint 1 summary
- Goal: deliver account access, role selection, event listing and event creation foundation.
- Sample completed stories: US01, US03, and partial US02.
- Sample impediment: agreeing on who is permitted to create Organizer accounts.
- Sample resolution: document the current role-based signup as a course-demo shortcut and identify organizer authorization as a production hardening task.

## Simulated client feedback
**Fictional sample only:** The Student Clubs Office representative asks whether registration can be closed manually before an event, even when seats remain. The team records the request and evaluates the effect on the data model, registration validation, user interface, and acceptance criteria.

## Simulated requirement change
Add an Organizer action to close or reopen event registration:
- Event has a `registration_open` boolean, defaulting to true.
- Only the event owner can toggle the setting.
- Students cannot register while registration is closed.
- The event page displays the current registration status.
- Acceptance scenario covers an Organizer closing registration.

The implementation is included in this project package as a proposed feature. The fictional request must not be represented as a real client statement.

## Simulated test-results table — NOT ACTUAL TEST OUTPUT
| Test area | Example expected result | Evidence status |
|---|---|---|
| Student registration | Registration is saved once | Scenario written; not run here |
| Organizer event management | Organizer can access own event tools | Scenario written; not run here |
| Attendee list | Owner can open attendee list | Scenario written; not run here |
| Registration closure | Closed events reject new registrations | Scenario written; not run here |
| Rails test suite | No failures | Not run |
| Cucumber suite | All scenarios pass | Not run |

Do not copy invented pass counts or claim that a suite passed. After running tests, replace this table with the exact command output, date, and environment.
