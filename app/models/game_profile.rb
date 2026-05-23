class GameProfile < ApplicationRecord
  ROLES = %w[support dps tank fill any].freeze
  RANKS = %w[bronze silver gold platinum diamond master grandmaster].freeze

  belongs_to :profile
  belongs_to :game

  validates :profile_id, uniqueness: { scope: :game_id }
  validates :role, inclusion: { in: ROLES }, allow_blank: true
  validates :rank, inclusion: { in: RANKS }, allow_blank: true
  validates :hours_per_week,
            numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 168 },
            allow_nil: true
end
