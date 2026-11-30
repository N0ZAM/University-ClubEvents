Given("the following demo accounts exist") do
  User.find_or_create_by!(email: "organizer@clubevents.test") do |u|
    u.name = "Demo Organizer"; u.password = "Password123!"; u.role = :organizer
  end
  User.find_or_create_by!(email: "student@clubevents.test") do |u|
    u.name = "Demo Student"; u.password = "Password123!"; u.role = :student
  end
end

Given("an upcoming event exists") do
  organizer = User.find_by!(email: "organizer@clubevents.test")
  @event = Event.find_or_create_by!(title: "Cucumber Test Event") do |e|
    e.organizer = organizer
    e.description = "An event created for acceptance testing."
    e.location = "Campus Hall"
    e.starts_at = 10.days.from_now
    e.capacity = 20
  end
end

When("I log in as {string} with password {string}") do |email, password|
  visit login_path
  fill_in "Email", with: email
  fill_in "Password", with: password
  click_button "Log in"
end

Then("I should see {string}") do |content|
  expect(page).to have_content(content)
end

When("I open the event") do
  visit event_path(@event)
end

When("I register for the event") do
  click_button "Register for event"
end

Then("my registration should be saved") do
  expect(Registration.exists?(user: User.find_by!(email: "student@clubevents.test"), event: @event)).to be true
end

Then("the event should appear in the upcoming events list") do
  visit events_path
  expect(page).to have_content(@event.title)
end


When("I close registration for the event") do
  click_button "Close registration"
end

Then("registration should be closed") do
  expect(@event.reload.registration_open?).to be false
  expect(page).to have_content("Registration: Closed")
end
