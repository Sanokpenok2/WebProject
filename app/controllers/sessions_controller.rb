class SessionsController < ApplicationController
  def new
    redirect_to feed_index_path if user_signed_in?
  end

  def create
    user = User.find_by(email: params[:email].to_s.downcase.strip)
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to stored_location_or(user.profile ? feed_index_path : new_profile_path),
                  notice: "Добро пожаловать, #{user.display_name}!"
    else
      flash.now[:alert] = "Неверный email или пароль."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to login_path, notice: "Вы вышли из аккаунта."
  end
end
