Feature: Organizer event management
  As an organizer
  I want to create and manage club events
  So that students can discover activities

  Background:
    Given the following demo accounts exist
    And an upcoming event exists

  Scenario: Organizer can view the event list
    When I log in as "organizer@clubevents.test" with password "Password123!"
    Then the event should appear in the upcoming events list
