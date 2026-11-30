class RegistrationsController < ApplicationController
  before_action :require_login
  before_action :require_student
  before_action :set_event

  def create
    @registration = @event.registrations.build(user: current_user)
    if @registration.save
      @registered = true
      flash.now[:notice] = "You are registered for this event."
    else
      @registered = false
      flash.now[:alert] = @registration.errors.full_messages.to_sentence
    end
    respond_to do |format|
      format.html { redirect_to @event, notice: flash[:notice], alert: flash[:alert] }
      format.turbo_stream
    end
  end

  def destroy
    @event.registrations.find_by(user: current_user)&.destroy
    @registered = false
    flash.now[:notice] = "Your registration was cancelled."
    respond_to do |format|
      format.html { redirect_to @event, notice: "Your registration was cancelled." }
      format.turbo_stream
    end
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end
end
