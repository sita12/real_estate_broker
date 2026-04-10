class Property < ApplicationRecord
  belongs_to :agent

  enum :property_type, { house: 0, apartment: 1, townhouse: 2, studio: 3 }
  enum :status, { active: 0, sold: 1, pending: 2 }

  validates :title, :suburb, :price, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :beds, :baths, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  scope :is_active, -> { where(status: :active) }
end
