# Product Backlog — ClubEvents

**Estimation scale:** Story points use a relative Fibonacci-style scale (1, 2, 3, 5, 8).  
**Priority:** P1 = highest.

| ID | User story (SMART) | Acceptance criteria | Priority | Points |
|---|---|---|---:|---:|
| US01 | As a visitor, I want to create an account and log in as a Student or Organizer so that I can access role-appropriate features. | Valid signup creates an account; invalid email/password is rejected; login succeeds with valid credentials and fails with invalid credentials. | P1 | 5 |
| US02 | As an Organizer, I want to create, view, edit, and delete my events so that club information stays current. | Event title, description, location, date/time and capacity are required; capacity must be positive; only the owning Organizer can modify/delete the event. | P1 | 8 |
| US03 | As a Student, I want to browse upcoming events so that I can find activities to attend. | Upcoming events are listed with title, date/time, location and organizer; event details are accessible. | P1 | 3 |
| US04 | As a Student, I want to register for and cancel an event so that I can manage my attendance. | Student can register once; duplicate registration is prevented; full events reject new registrations; cancellation removes the registration. | P1 | 5 |
| US05 | As an Organizer, I want to see the attendee list for my event so that I can prepare check-in. | Only the event owner can view the attendee list; list displays student name, email and registration time. | P2 | 3 |
| US06 | As a user, I want registration status to update without a full page reload so that the interaction feels responsive. | Turbo Frame updates the registration panel after register/cancel; user remains on the event page. | P2 | 3 |
| US07 | As a Student, I want to see whether an event is full so that I know if registration is possible. | Event page shows remaining capacity; registration is disabled/rejected when capacity is reached. | P2 | 2 |

## Sprint allocation (proposed)
- **Sprint 1:** US01, US03, initial US02 (account access, event listing/details, event creation).
- **Sprint 2:** Complete US02, US04, US05, US06, US07 and acceptance tests.

## Client approval
Backlog review date: [TO COMPLETE]  
Approved by client: [TO CONFIRM]  
Changes requested: [RECORD ACTUAL CLIENT FEEDBACK]
