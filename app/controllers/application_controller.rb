class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  helper_method :current_user, :user_signed_in?

  private

  def current_user
    return @current_user if defined?(@current_user)

    @current_user = User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def user_signed_in?
    current_user.present?
  end

  def authenticate_user!
    return if user_signed_in?

    session[:return_to] = request.fullpath if request.get?
    redirect_to login_path, alert: "Войдите, чтобы продолжить."
  end

  def require_profile!
    return unless user_signed_in?
    return if current_user.profile.present?

    redirect_to new_profile_path, notice: "Сначала создайте свою анкету."
  end

  def stored_location_or(default)
    session.delete(:return_to) || default
  end
end
