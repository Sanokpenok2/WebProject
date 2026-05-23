class ChatRoom < ApplicationRecord
  belongs_to :match
  has_many :messages, -> { order(:created_at) }, dependent: :destroy

  delegate :participants, to: :match

  def includes_user?(user)
    participants.map(&:id).include?(user.id)
  end

  def other_user(current_user)
    match.other_user(current_user)
  end
end
