# ClubEvents — 10-Minute Demo Script

**Presenter:** [ASSIGN PRESENTER]  
**Demo environment:** [LOCAL URL OR DEPLOYED URL]  
**Repository:** [GITHUB URL]

| Time | Demonstration |
|---|---|
| 0:00–1:00 | Introduce the problem, client, and project goal. |
| 1:00–2:00 | Sign up/log in and explain Student vs Organizer roles. |
| 2:00–4:00 | As Organizer, create an event and show validation. |
| 4:00–5:00 | Edit and delete an owned event (use a safe demo event). |
| 5:00–7:00 | As Student, browse event details, register, and cancel. Highlight the Turbo Frame update. |
| 7:00–8:00 | As Organizer, open the attendee list and explain access control. |
| 8:00–9:00 | Show Cucumber features and test results (only if actually passing). |
| 9:00–10:00 | Summarize client feedback/change, collaboration evidence, and lessons learned. |

## Q&A preparation
- **Why Rails?** It provides conventions for MVC, routing, persistence, validations, and associations.
- **How are roles handled?** Users have a role enum; controller guards restrict organizer and student actions.
- **How are duplicate registrations prevented?** Model validation and a unique database index on user/event.
- **How does the page update without a reload?** Turbo Stream replaces the registration frame.
- **How is capacity enforced?** Registration validates that the event has remaining capacity.
- **What evidence demonstrates teamwork?** GitHub commits, feature branches, reviewed pull requests, and individual peer evaluations.
