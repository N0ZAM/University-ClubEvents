# ClubEvents — SENG 361 Team Project

A Ruby on Rails application for university student clubs to publish events and for students to register. Organizers manage their own events and attendee lists, and can close or reopen registration.

## Team
| Member | University ID | Proposed initial role |
|---|---:|---|
| Norah Saleh Al-Romizan | 202209105 | Product Owner |
| Rana Dakheel Al-Rashidi | 202200326 | Scrum Master |
| Tithkar Suliman Alyahya | 202206075 | Developer |
| Norah Zamil Alsabhan | 202204870 | Developer |
| Fatimah Faleh Belal | 202207302 | Developer |

## Stack
Ruby 3.4.x, Rails 8.1.x, SQLite, Turbo Rails, Importmap, Cucumber, Capybara.

## Setup on Windows
Open Command Prompt in this extracted folder and run:
```bat
ruby -v
rails -v
bundle install
bin\rails db:prepare
bin\rails db:seed
bin\rails server
```
Open `http://127.0.0.1:3000`.

If `bin\rails` is not executable in your shell, use:
```bat
ruby bin\rails db:prepare
ruby bin\rails db:seed
ruby bin\rails server
```

## Demo accounts
- Organizer: `organizer@clubevents.test` / `Password123!`
- Student: `student@clubevents.test` / `Password123!`

These are local demo credentials only. Do not use them in production.

## Tests
```bat
bundle exec cucumber
rails test
```
Test scenarios are supplied but have not been executed in this package-generation session. Record actual results after running them.

## Important
- The `docs/Virtual_Execution_Record.md` is explicitly simulated educational material, not evidence of real meetings, client approval, test execution, or deployment.
- Complete actual meeting dates, repository URL, pull request/review evidence, and peer evaluations.
- Organizer self-signup is enabled as a classroom demonstration shortcut. A production deployment should restrict Organizer account creation to authorized staff.
- Before public deployment, add production secrets, authorization hardening, HTTPS, and database/concurrency protections.
