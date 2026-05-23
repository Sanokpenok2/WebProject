class MatchesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_profile!

  def index
    @matches = current_user.matches.includes(:user_a, :user_b, :chat_room)
                           .order(created_at: :desc)
    @pending_likes = current_user.received_likes
                                 .where.not(from_user_id: current_user.liked_user_ids)
                                 .includes(from_user: { profile: { game_profiles: :game } })
                                 .order(created_at: :desc)
  end
end
