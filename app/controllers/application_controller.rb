class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    redirect_to login_path, alert: "Please log in first." unless logged_in?
  end

  def require_organizer
    redirect_to root_path, alert: "Organizer access required." unless current_user&.organizer?
  end

  def require_student
    redirect_to root_path, alert: "Student access required." unless current_user&.student?
  end
end
