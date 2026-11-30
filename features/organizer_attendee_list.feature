Feature: Organizer attendee list
  As an organizer
  I want to view the students registered for my event
  So that I can prepare attendance

  Background:
    Given the following demo accounts exist
    And an upcoming event exists

  Scenario: Organizer opens the attendee list
    When I log in as "organizer@clubevents.test" with password "Password123!"
    And I open the event
    Then I should see "View attendee list"
