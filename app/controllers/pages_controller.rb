class PagesController < ApplicationController
  def home
    redirect_to(feed_index_path) and return if user_signed_in?
  end
end
