class PortfolioItem < ApplicationRecord
  validates :title, presence: true

  # Supports multiple media files (images/videos)
  has_many_attached :media

  scope :ordered, -> { order(:position) }
end
