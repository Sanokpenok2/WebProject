class User < ApplicationRecord
  has_secure_password

  has_one :profile, dependent: :destroy

  has_many :sent_likes,     class_name: "Like", foreign_key: :from_user_id, dependent: :destroy
  has_many :received_likes, class_name: "Like", foreign_key: :to_user_id,   dependent: :destroy

  has_many :matches_as_a, class_name: "Match", foreign_key: :user_a_id, dependent: :destroy
  has_many :matches_as_b, class_name: "Match", foreign_key: :user_b_id, dependent: :destroy

  has_many :messages, dependent: :destroy

  EMAIL_REGEX = /\A[^@\s]+@[^@\s]+\z/

  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: EMAIL_REGEX }
  validates :password, length: { minimum: 6 }, if: -> { password.present? }

  before_save :normalize_email

  def matches
    Match.where("user_a_id = :id OR user_b_id = :id", id: id)
  end

  def matched_user_ids
    matches.pluck(:user_a_id, :user_b_id).flatten.uniq - [id]
  end

  def liked_user_ids
    sent_likes.pluck(:to_user_id)
  end

  def likers_ids
    received_likes.pluck(:from_user_id)
  end

  def display_name
    profile&.nickname.presence || email.split("@").first
  end

  private

  def normalize_email
    self.email = email.to_s.downcase.strip
  end
end
