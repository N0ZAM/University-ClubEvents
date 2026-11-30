Feature: Student event registration
  As a student
  I want to register for an event
  So that I can attend a club activity

  Background:
    Given the following demo accounts exist
    And an upcoming event exists

  Scenario: Student successfully registers for an event
    When I log in as "student@clubevents.test" with password "Password123!"
    And I open the event
    And I register for the event
    Then my registration should be saved
    And I should see "You are registered for this event."
