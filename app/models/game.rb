class Game < ApplicationRecord
  has_many :game_profiles, dependent: :destroy
  has_many :profiles, through: :game_profiles

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true

  before_validation :assign_slug, if: -> { slug.blank? && name.present? }

  scope :ordered, -> { order(:name) }

  def to_param
    slug
  end

  private

  def assign_slug
    base = name.to_s.downcase.gsub(/[^a-z0-9]+/, "-").gsub(/(^-|-$)/, "")
    self.slug = base.presence || SecureRandom.hex(4)
  end
end
