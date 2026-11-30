# Requirements Traceability Matrix

| Assignment requirement | Implementation / evidence |
|---|---|
| Signup/login | `UsersController`, `SessionsController`, `User` |
| Two roles | `User.role` enum (`student`, `organizer`) |
| Main resource CRUD | `EventsController` + event views |
| Validations | `Event` model validations |
| Active Record association | Event–Registration–User `has_many :through` |
| Student registration | `RegistrationsController`, `Registration` |
| Organizer attendee list | `EventsController#attendees` |
| AJAX / no full reload | Turbo Frame and Turbo Stream templates |
| 3+ Cucumber scenarios | `features/*.feature` |
| README / local run | `README.md` and `docs/README_AR.md` |
| Team Charter | `docs/Team_Charter.md` |
| Backlog + story points | `docs/Product_Backlog.md` |
| Sprint notes and client change | `docs/Sprint_1_Plan_and_Notes.md`, `docs/Sprint_2_Plan_Review_and_Change.md` |
| Final report | `docs/Final_Report.md` |
| Peer evaluation | `docs/Peer_Evaluation_Guide.md` |
| 10-minute demo | `docs/Demo_Script_10_Minutes.md` |
