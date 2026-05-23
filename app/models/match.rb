class Match < ApplicationRecord
  belongs_to :user_a, class_name: "User"
  belongs_to :user_b, class_name: "User"

  has_one :chat_room, dependent: :destroy

  validates :user_a_id, uniqueness: { scope: :user_b_id }
  validate :ordered_users
  validate :different_users

  def participants
    [user_a, user_b]
  end

  def other_user(current_user)
    current_user.id == user_a_id ? user_b : user_a
  end

  def ensure_chat_room!
    chat_room || create_chat_room!
  end

  private

  def ordered_users
    return if user_a_id.nil? || user_b_id.nil?

    errors.add(:base, "user_a_id должен быть меньше user_b_id") if user_a_id > user_b_id
  end

  def different_users
    errors.add(:base, "Пользователи должны быть разными") if user_a_id == user_b_id
  end
end
