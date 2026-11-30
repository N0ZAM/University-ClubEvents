Feature: Organizer controls event registration
  As an Organizer
  I want to close registration for my event
  So that I can finalize the attendee list

  Background:
    Given the following demo accounts exist
    And an upcoming event exists

  Scenario: Organizer closes registration
    When I log in as "organizer@clubevents.test" with password "Password123!"
    And I open the event
    And I close registration for the event
    Then registration should be closed
