class ProfilesController < ApplicationController
  before_action :authenticate_user!

  def show
    @profile = current_user.profile
    redirect_to new_profile_path, notice: "Сначала создайте анкету." and return unless @profile
  end

  def new
    redirect_to edit_profile_path and return if current_user.profile
    @profile = current_user.build_profile(avatar_color: Profile::AVATAR_COLORS.sample)
    @profile.game_profiles.build
  end

  def create
    @profile = current_user.build_profile(profile_params)

    if @profile.save
      redirect_to profile_path, notice: "Анкета создана!"
    else
      @profile.game_profiles.build if @profile.game_profiles.empty?
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @profile = current_user.profile or redirect_to(new_profile_path) and return
    @profile.game_profiles.build if @profile.game_profiles.empty?
  end

  def update
    @profile = current_user.profile

    if @profile.update(profile_params)
      redirect_to profile_path, notice: "Анкета обновлена."
    else
      @profile.game_profiles.build if @profile.game_profiles.empty?
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def profile_params
    params.require(:profile).permit(
      :nickname, :age, :gender, :country, :language, :voice_chat, :playstyle, :bio, :avatar_color,
      game_profiles_attributes: [:id, :game_id, :rank, :role, :hours_per_week, :_destroy]
    )
  end
end
