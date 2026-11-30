# Sprint 2 — Plan, Review and Requirement Change

**Sprint goal:** Complete student registration, organizer attendee management, responsive registration updates, and acceptance tests.

## Planned stories
US02 completion, US04, US05, US06, US07.

## Proposed requirement change — example only
**Status: PROPOSED EXAMPLE — NOT CONFIRMED BY CLIENT.**

Suggested change to validate with the client: "An Organizer can close registration for an event before its start time, even if capacity remains."

Why it may be useful: Organizers may need to finalize attendance lists before the event begins.

Impact analysis:
- Add a `registration_open` boolean to Event (default true).
- Add a control for the event owner to open/close registration.
- Prevent Student registrations when registration is closed.
- Display a clear closed-registration message.
- Add Cucumber scenarios for open and closed registration.
- Estimate: 3 additional story points (team to re-estimate).

**Actual client request:** [REPLACE WITH THE REQUIREMENT THE CLIENT ACTUALLY REQUESTED, OR WRITE "No change requested."]  
**Client decision/date:** [TO COMPLETE]  
**Team response and implementation:** [TO COMPLETE]  
**Acceptance evidence:** [ADD TEST/DEMO/PR LINKS]

## Sprint review
- Demoed features: [TO COMPLETE]
- Client feedback: [RECORD VERBATIM OR ACCURATE SUMMARY]
- Accepted stories: [TO COMPLETE]
- Deferred stories: [TO COMPLETE]
