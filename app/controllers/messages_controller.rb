class MessagesController < ApplicationController
  before_action :authenticate_user!

  def create
    chat_room = ChatRoom.find(params[:chat_room_id])
    redirect_to matches_path, alert: "Нет доступа." and return unless chat_room.includes_user?(current_user)

    message = chat_room.messages.build(message_params.merge(user: current_user))

    if message.save
      redirect_to chat_room_path(chat_room)
    else
      redirect_to chat_room_path(chat_room), alert: message.errors.full_messages.to_sentence
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end
