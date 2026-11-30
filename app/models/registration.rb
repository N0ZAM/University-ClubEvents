class Registration < ApplicationRecord
  belongs_to :user
  belongs_to :event

  validates :user_id, uniqueness: { scope: :event_id, message: "is already registered for this event" }
  validate :student_only
  validate :event_registration_is_open
  validate :event_has_capacity

  private

  def student_only
    errors.add(:user, "must have the Student role") unless user&.student?
  end

  def event_registration_is_open
    errors.add(:event, "registration is closed") if event && !event.registration_open?
  end

  def event_has_capacity
    errors.add(:event, "is full") if event && event.full?
  end
end
