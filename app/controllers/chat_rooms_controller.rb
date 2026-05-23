class ChatRoomsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_profile!

  def show
    @chat_room = ChatRoom.includes(messages: :user, match: [:user_a, :user_b]).find(params[:id])
    redirect_to matches_path, alert: "У вас нет доступа к этому чату." and return unless @chat_room.includes_user?(current_user)

    @other_user = @chat_room.other_user(current_user)
    @messages   = @chat_room.messages
    @message    = Message.new
  end
end
