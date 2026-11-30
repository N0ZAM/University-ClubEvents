class HealthController < ActionController::Base
  def show
    render plain: "ClubEvents is running"
  end
end
