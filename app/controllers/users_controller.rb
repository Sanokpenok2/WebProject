class UsersController < ApplicationController
  before_action :authenticate_user!, only: [:like]

  def new
    redirect_to feed_index_path and return if user_signed_in?

    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      redirect_to new_profile_path, notice: "Регистрация прошла успешно! Создайте анкету."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def like
    target = User.find(params[:id])
    redirect_to feed_index_path, alert: "Нельзя лайкнуть самого себя." and return if target == current_user

    like = current_user.sent_likes.find_or_initialize_by(to_user_id: target.id)
    notice =
      if like.persisted?
        "Вы уже лайкнули этого игрока."
      elsif like.save
        if like.mutual?
          "Взаимный лайк! Чат открыт."
        else
          "Лайк отправлен."
        end
      else
        like.errors.full_messages.to_sentence
      end

    redirect_to feed_index_path, notice: notice
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end
