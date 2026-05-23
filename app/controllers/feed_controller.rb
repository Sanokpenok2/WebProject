class FeedController < ApplicationController
  before_action :authenticate_user!
  before_action :require_profile!

  def index
    @profile = current_user.profile
    @games = Game.ordered

    @filters = {
      game_id:    params[:game_id].presence,
      role:       params[:role].presence,
      rank:       params[:rank].presence,
      language:   params[:language].presence,
      country:    params[:country].presence,
      playstyle:  params[:playstyle].presence,
      voice_chat: params[:voice_chat].presence,
      age_min:    params[:age_min].presence,
      age_max:    params[:age_max].presence
    }

    candidates = candidate_profiles_scope
    @profiles = MatchingService.new(@profile, candidates, @filters).call.first(30)
  end

  def pass
    redirect_to feed_index_path
  end

  private

  def candidate_profiles_scope
    excluded_ids = [current_user.id] + current_user.liked_user_ids + current_user.matched_user_ids

    scope = Profile.complete
                   .where.not(user_id: excluded_ids)
                   .includes(:user, game_profiles: :game)

    if @filters[:game_id].present?
      scope = scope.joins(:game_profiles).where(game_profiles: { game_id: @filters[:game_id] })
    end

    if @filters[:role].present?
      scope = scope.joins(:game_profiles).where(game_profiles: { role: @filters[:role] })
    end

    if @filters[:rank].present?
      scope = scope.joins(:game_profiles).where(game_profiles: { rank: @filters[:rank] })
    end

    scope = scope.where(language: @filters[:language])   if @filters[:language].present?
    scope = scope.where(country: @filters[:country])     if @filters[:country].present?
    scope = scope.where(playstyle: @filters[:playstyle]) if @filters[:playstyle].present?

    if @filters[:voice_chat].present?
      scope = scope.where(voice_chat: ActiveModel::Type::Boolean.new.cast(@filters[:voice_chat]))
    end

    scope = scope.where("age >= ?", @filters[:age_min].to_i) if @filters[:age_min].present?
    scope = scope.where("age <= ?", @filters[:age_max].to_i) if @filters[:age_max].present?

    scope.distinct
  end
end
