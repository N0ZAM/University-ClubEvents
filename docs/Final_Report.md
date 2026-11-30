# ClubEvents — Final Project Report

**SENG 361 | Team Project | Option 1**

## Project Overview
ClubEvents is a web-based event management system proposed for the University Student Clubs Office. Clubs publish events, students discover and register for events, and organizers review attendee lists.

## Team Members
| Name | University ID |
|---|---|
| Norah Saleh Al-Romizan | 202209105 |
| Rana Dakheel Al-Rashidi | 202200326 |
| Tithkar Suliman Alyahya | 202206075 |
| Norah Zamil Alsabhan | 202204870 |
| Fatimah Faleh Belal | 202207302 |


## Project Objectives
- Signup/login with student and organizer roles.
- Full CRUD for events with validations.
- Student event registration and cancellation.
- Organizer attendee lists.
- An AJAX/Turbo Stream interaction that updates registration status without a full page reload.
- At least three Cucumber acceptance scenarios.

## Planning and Agile Process
The team uses a lightweight Scrum approach with a Product Owner, Scrum Master, and developers. The Product Backlog prioritizes authentication, event management, student registration, attendee visibility, registration availability, and asynchronous status updates. Story points are relative estimates. See `Product_Backlog.md`, `Team_Charter.md`, and the sprint documents.

## System Design
The main entities are User, Event, and Registration. Users have roles. Organizers own events; events have many registrations; students have many registrations; each registration belongs to one event and one student. Role checks protect organizer-only actions.

## Client Requirement Change
A simulated client request adds an organizer control to close or reopen registration while keeping the event visible. The Event model stores registration availability; the registration action checks it before creating a record. Acceptance criteria are documented in the Sprint 2 and traceability files.

## Testing and Delivery Status
Cucumber feature files are included for event management, student registration, attendee lists, and registration closure. They define acceptance scenarios but are not evidence of passing tests. The application has not yet been verified in the team's Windows environment or deployed publicly. Before submission, run the app and test suite, record actual results, complete the live demo, verify GitHub commits and reviews, and replace simulated meeting/client records with actual evidence.

## Collaboration and Retrospective
Use a shared GitHub repository, feature branches, pull requests, meaningful commits, and code reviews. Each member must contribute code and review at least two teammate pull requests. Strengths include a clear division of user journeys and a data model aligned with the requirements. Improvements include early environment verification, real test execution, frequent small pull requests, and accurate recording of client feedback.

## Conclusion
ClubEvents covers the central workflow for university club events: event publishing, student registration, and organizer attendee management. The package includes application source and supporting planning, testing, and presentation documents. Final submission still requires actual execution, acceptance testing, client demonstration, collaboration evidence, and final repository/deployment links.

*This report does not claim that unperformed tests, meetings, deployment, or client acceptance have occurred.*
