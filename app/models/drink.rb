class Drink < ApplicationRecord
  validates :name, :size, :sugar_content, :drink_type, presence: true
  validates :size, :sugar_content, numericality: { greater_than_or_equal_to: 0 }
end
