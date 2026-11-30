class Event < ApplicationRecord
  belongs_to :organizer, class_name: "User"
  has_many :registrations, dependent: :destroy
  has_many :students, through: :registrations, source: :user

  validates :title, :description, :location, :starts_at, presence: true
  validates :capacity, numericality: { only_integer: true, greater_than: 0 }
  validate :starts_at_must_be_in_the_future, on: :create

  scope :upcoming, -> { where("starts_at >= ?", Time.current).order(:starts_at) }

  def registered_by?(user)
    registrations.exists?(user: user)
  end

  def full?
    registrations.count >= capacity
  end

  private

  def starts_at_must_be_in_the_future
    errors.add(:starts_at, "must be in the future") if starts_at.present? && starts_at <= Time.current
  end
end
