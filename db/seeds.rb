organizer = User.find_or_create_by!(email: "organizer@clubevents.test") do |user|
  user.name = "Demo Organizer"
  user.password = "Password123!"
  user.password_confirmation = "Password123!"
  user.role = :organizer
end

User.find_or_create_by!(email: "student@clubevents.test") do |user|
  user.name = "Demo Student"
  user.password = "Password123!"
  user.password_confirmation = "Password123!"
  user.role = :student
end

Event.find_or_create_by!(title: "Welcome Week Meetup") do |item|
  item.description = "Meet fellow students and discover the university clubs."
  item.location = "Main Campus Hall"
  item.starts_at = 14.days.from_now.change(hour: 16)
  item.capacity = 40
  item.organizer = organizer
  item.registration_open = true
end

puts "Demo organizer: organizer@clubevents.test / Password123!"
puts "Demo student: student@clubevents.test / Password123!"
