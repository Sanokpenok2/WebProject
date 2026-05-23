class Like < ApplicationRecord
  belongs_to :from_user, class_name: "User"
  belongs_to :to_user,   class_name: "User"

  validates :from_user_id, uniqueness: { scope: :to_user_id }
  validate  :cannot_like_self

  after_create :create_match_if_mutual!

  def mutual?
    Like.exists?(from_user_id: to_user_id, to_user_id: from_user_id)
  end

  private

  def cannot_like_self
    errors.add(:to_user_id, "нельзя лайкнуть самого себя") if from_user_id == to_user_id
  end

  def create_match_if_mutual!
    return unless mutual?

    user_a_id, user_b_id = [from_user_id, to_user_id].minmax
    match = Match.find_or_create_by!(user_a_id: user_a_id, user_b_id: user_b_id)
    match.ensure_chat_room!
  end
end
