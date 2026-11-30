class EventsController < ApplicationController
  before_action :require_login
  before_action :set_event, only: %i[show edit update destroy attendees]
  before_action :require_organizer, only: %i[new create edit update destroy attendees toggle_registration]
  before_action :authorize_event_owner, only: %i[edit update destroy attendees toggle_registration]

  def index
    @events = Event.includes(:organizer).upcoming
  end

  def show
    @registration = @event.registrations.find_by(user: current_user)
  end

  def new
    @event = Event.new
  end

  def create
    @event = current_user.organized_events.build(event_params)
    if @event.save
      redirect_to @event, notice: "Event created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @event.update(event_params)
      redirect_to @event, notice: "Event updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy
    redirect_to events_path, notice: "Event deleted."
  end

  def attendees
    @registrations = @event.registrations.includes(:user)
  end

  def toggle_registration
    @event.update!(registration_open: !@event.registration_open?)
    redirect_to @event, notice: @event.registration_open? ? "Registration is now open." : "Registration is now closed."
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def event_params
    params.require(:event).permit(:title, :description, :location, :starts_at, :capacity)
  end

  def authorize_event_owner
    redirect_to root_path, alert: "You can only manage your own events." unless @event.organizer == current_user
  end
end
