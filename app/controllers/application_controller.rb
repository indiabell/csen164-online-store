class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  include CurrentCart
  before_action :set_cart

  helper_method :current_user, :logged_in?, :admin?

  private

  def current_user
    if session[:user_id]
      @current_user ||= User.find_by(id: session[:user_id])
    end
  end

  def logged_in?
    current_user != nil
  end

  def admin?
    logged_in? && current_user.admin
  end

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "Please log in first."
    end
  end

  def require_admin
    unless admin?
      redirect_to root_path, alert: "You are not allowed to do that."
    end
  end
end