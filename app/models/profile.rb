class Profile < ApplicationRecord
  GENDERS    = %w[male female other].freeze
  PLAYSTYLES = %w[casual competitive hardcore role_play].freeze
  LANGUAGES  = %w[Русский English Español Deutsch Français Polski 中文].freeze

  AVATAR_COLORS = %w[
    #6366f1 #ec4899 #f59e0b #10b981 #ef4444 #0ea5e9 #8b5cf6 #14b8a6
  ].freeze

  belongs_to :user

  has_many :game_profiles, dependent: :destroy
  has_many :games, through: :game_profiles

  accepts_nested_attributes_for :game_profiles, allow_destroy: true,
                                                reject_if: ->(attrs) { attrs[:game_id].blank? }

  validates :nickname, presence: true, uniqueness: true, length: { in: 2..30 }
  validates :age, numericality: { only_integer: true, greater_than_or_equal_to: 10, less_than_or_equal_to: 99 }, allow_nil: true
  validates :gender,    inclusion: { in: GENDERS },    allow_blank: true
  validates :playstyle, inclusion: { in: PLAYSTYLES }, allow_blank: true
  validates :avatar_color, presence: true

  scope :complete, -> { where.not(nickname: [nil, ""]) }

  def initials
    nickname.to_s.strip.split(/\s+/).first(2).map { |part| part[0] }.join.upcase
  end
end
