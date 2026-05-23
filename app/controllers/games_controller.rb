class GamesController < ApplicationController
  before_action :authenticate_user!

  def index
    @games = Game.ordered.includes(:profiles)
  end
end
